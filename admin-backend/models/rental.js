//import mongoose from "mongoose";
//import { Seller } from "./seller.model.js";
//
//// Counter for sequence numbers
//const counterSchema = new mongoose.Schema({
//  _id: String,
//  seq: { type: Number, default: 0 },
//});
//const Counter = mongoose.models.Counter || mongoose.model("Counter", counterSchema);
//
//async function getNextSequence(prefix) {
//  const ret = await Counter.findByIdAndUpdate(
//    prefix,
//    { $inc: { seq: 1 } },
//    { new: true, upsert: true }
//  ).lean();
//  return ret.seq;
//}
//
//const rentalSchema = new mongoose.Schema(
//  {
//    rentalId: { type: String, unique: true }, // Auto-generated like SELLERID + R + 0001
//    name: { type: String, required: true },
//    brand: { type: String },
//    location: { type: String },
//    pricePerHour: { type: Number, required: true },
//    pricePerDay: { type: Number, required: true },
//    description: { type: String },
//    image: { type: String },
//    quantity: { type: Number, default: 1 },
//    status: { type: String, default: "pending" },
//    sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
//    sellerCustomId: { type: String },
//  },
//  { timestamps: true }
//);
//
//// Pre-save hook to generate rentalId
//rentalSchema.pre("save", async function (next) {
//  if (this.isNew && !this.rentalId) {
//    const seller = await Seller.findById(this.sellerId);
//    if (!seller) throw new Error("Seller not found");
//
//    const prefix = seller.customId + "R";
//    const nextSeq = await getNextSequence(prefix);
//    this.rentalId = prefix + String(nextSeq).padStart(4, "0");
//    this.sellerCustomId = seller.customId;
//  }
//  next();
//});
//
//export const Rental = mongoose.models.Rental || mongoose.model("Rental", rentalSchema);


//import mongoose from "mongoose";
//import { Seller } from "./seller.model.js";
//
//const rentalSchema = new mongoose.Schema(
//  {
//    rentalId: { type: String, unique: true }, // Auto-generated per seller
//    name: { type: String, required: true },
//    brand: { type: String },
//    location: { type: String },
//    pricePerHour: { type: Number, required: true },
//    pricePerDay: { type: Number, required: true },
//    description: { type: String },
//    image: { type: String },
//    quantity: { type: Number, default: 1 },
//    status: { type: String, default: "pending" },
//    sellerId: { type: String, required: true }, // stores Seller.customId
//  },
//  { timestamps: true }
//);
//
//// Auto-generate rentalId per seller
//rentalSchema.pre("save", async function (next) {
//  try {
//    if (this.isNew && !this.rentalId && this.sellerId) {
//      const seller = await Seller.findOne({ customId: this.sellerId });
//      if (!seller) throw new Error("Seller not found");
//
//      const count = await mongoose.models.Rental.countDocuments({ sellerId: this.sellerId });
//      const rentalNumber = String(count + 1).padStart(4, "0");
//      this.rentalId = `${seller.customId}R${rentalNumber}`;
//    }
//    next();
//  } catch (err) {
//    next(err);
//  }
//});
//
//// Optional: helper to get rentals with seller info
//rentalSchema.statics.getWithSellerInfo = async function () {
//  return this.aggregate([
//    {
//      $lookup: {
//        from: "sellers",
//        localField: "sellerId",
//        foreignField: "customId",
//        as: "sellerInfo",
//      },
//    },
//    { $unwind: "$sellerInfo" },
//    {
//      $project: {
//        rentalId: 1,
//        name: 1,
//        brand: 1,
//        location: 1,
//        pricePerHour: 1,
//        pricePerDay: 1,
//        description: 1,
//        image: 1,
//        quantity: 1,
//        status: 1,
//        sellerId: 1,
//        "sellerInfo.email": 1,
//        "sellerInfo.phoneNumber": 1,
//      },
//    },
//  ]);
//};
//
//export const Rental = mongoose.models.Rental || mongoose.model("Rental", rentalSchema);

import mongoose from "mongoose";

const rentalSchema = new mongoose.Schema(
  {
    rentalId: { type: String, unique: true },
    uin: { type: String, required: true, unique: true },
    name: { type: String, required: true },
    brand: String,
    location: String,
    pricePerHour: Number,
    pricePerDay: Number,
    description: String,
    image: String,
    quantity: { type: Number, default: 1 },
    status: { type: String, default: "pending" },
    sellerId: { type: String, required: true }, // stores Seller.customId
  },
  { timestamps: true }
);

// Optional: helper to get rentals with seller info
rentalSchema.statics.getWithSellerInfo = async function () {
  const rentals = await this.find();
  const sellers = await mongoose.model("Seller").find();
  return rentals.map((r) => {
    const s = sellers.find((sel) => sel.customId === r.sellerId);
    return {
      ...r.toObject(),
      sellerInfo: {
        email: s?.email || null,
        phoneNumber: s?.phoneNumber || null,
      },
    };
  });
};

// Optional: auto-generate rentalId per seller
rentalSchema.pre("save", async function (next) {
  try {
    if (this.isNew && !this.rentalId && this.sellerId) {
      const seller = await mongoose.model("Seller").findOne({ customId: this.sellerId });
      if (!seller) throw new Error("Seller not found");

      const count = await mongoose.models.Rental.countDocuments({ sellerId: this.sellerId });
      const rentalNumber = String(count + 1).padStart(4, "0");
      this.rentalId = `${seller.customId}R${rentalNumber}`;
    }
    next();
  } catch (err) {
    next(err);
  }
});

export const Rental = mongoose.models.Rental || mongoose.model("Rental", rentalSchema);
