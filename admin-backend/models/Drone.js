import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

const droneSchema = new mongoose.Schema(
  {
    droneId: { type: String, unique: true },
    name: { type: String, required: true },
    brand: { type: String, required: true },
    uin: { type: String, required: true, unique: true },
    price: { type: Number, required: true },
    description: { type: String, required: true },
    image: { type: String },
    status: { type: String, default: "pending" },
    wishlist: [
      {
        userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
        addedAt: { type: Date, default: Date.now },
      },
    ],
    sellerId: { type: String, required: true }, // stores Seller.customId
  },
  { timestamps: true }
);

// Auto-generate droneId per seller
droneSchema.pre("save", async function (next) {
  try {
    if (this.isNew && !this.droneId && this.sellerId) {
      const seller = await Seller.findOne({ customId: this.sellerId });
      if (!seller) throw new Error("Seller not found");

      const count = await mongoose.models.Drone.countDocuments({ sellerId: this.sellerId });
      const droneNumber = String(count + 1).padStart(4, "0");
      this.droneId = `${seller.customId}D${droneNumber}`;
    }
    next();
  } catch (err) {
    next(err);
  }
});

// Optional: helper to get drones with seller info
//droneSchema.statics.getWithSellerInfo = async function () {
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
//        droneId: 1,
//        name: 1,
//        brand: 1,
//        uin: 1,
//        price: 1,
//        description: 1,
//        image: 1,
//        status: 1,
//        wishlist: 1,
//        sellerId: 1,
//        "sellerInfo.email": 1,
//        "sellerInfo.phoneNumber": 1,
//      },
//    },
//  ]);
//};

export const Drone = mongoose.models.Drone || mongoose.model("Drone", droneSchema);
