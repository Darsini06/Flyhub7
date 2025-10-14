import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

// Counter for sequence numbers
const counterSchema = new mongoose.Schema({
  _id: String,
  seq: { type: Number, default: 0 },
});
const Counter = mongoose.models.Counter || mongoose.model("Counter", counterSchema);

async function getNextSequence(prefix) {
  const ret = await Counter.findByIdAndUpdate(
    prefix,
    { $inc: { seq: 1 } },
    { new: true, upsert: true }
  ).lean();
  return ret.seq;
}

const rentalSchema = new mongoose.Schema(
  {
    rentalId: { type: String, unique: true }, // Auto-generated like SELLERID + R + 0001
    name: { type: String, required: true },
    brand: { type: String },
    location: { type: String },
    pricePerHour: { type: Number, required: true },
    pricePerDay: { type: Number, required: true },
    description: { type: String },
    image: { type: String },
    quantity: { type: Number, default: 1 },
    status: { type: String, default: "pending" },
    sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
    sellerCustomId: { type: String },
  },
  { timestamps: true }
);

// Pre-save hook to generate rentalId
rentalSchema.pre("save", async function (next) {
  if (this.isNew && !this.rentalId) {
    const seller = await Seller.findById(this.sellerId);
    if (!seller) throw new Error("Seller not found");

    const prefix = seller.customId + "R";
    const nextSeq = await getNextSequence(prefix);
    this.rentalId = prefix + String(nextSeq).padStart(4, "0");
    this.sellerCustomId = seller.customId;
  }
  next();
});

export const Rental = mongoose.models.Rental || mongoose.model("Rental", rentalSchema);
