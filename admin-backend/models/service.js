import mongoose from "mongoose";
import { Seller } from "./seller.model.js"; // Import Seller model for ID

// Counter schema for generating incremental IDs
const counterSchema = new mongoose.Schema({
  _id: String,
  seq: { type: Number, default: 0 },
});
const Counter = mongoose.models.Counter || mongoose.model("Counter", counterSchema);

// Helper function to get next sequence number
async function getNextSequence(prefix) {
  const ret = await Counter.findByIdAndUpdate(
    prefix,
    { $inc: { seq: 1 } },
    { new: true, upsert: true }
  ).lean();
  return ret.seq;
}

// Wishlist subdocument
const wishlistSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
  addedAt: { type: Date, default: Date.now },
});

// Service schema
const serviceSchema = new mongoose.Schema(
  {
    serviceId: { type: String, unique: true }, // Auto-generated
    name: { type: String, required: true },
    specificDrone: { type: String, required: true },
    experience: { type: Number, required: true },
    location: { type: String, required: true },
    description: { type: String },
    price: { type: Number, required: true },
    image: { type: String },
    quantity: { type: Number, default: 1 },
    status: { type: String, default: "pending" },
    wishlist: [wishlistSchema],
    sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
    sellerCustomId: { type: String },
  },
  { timestamps: true }
);

// Pre-save hook to generate serviceId
serviceSchema.pre("save", async function (next) {
  if (this.isNew && !this.serviceId) {
    const seller = await Seller.findById(this.sellerId);
    if (!seller) throw new Error("Seller not found");

    const prefix = seller.customId + "SS"; // e.g., SELLER0001SS
    const nextSeq = await getNextSequence(prefix);

    this.serviceId = prefix + String(nextSeq).padStart(4, "0");
    this.sellerCustomId = seller.customId;
  }
  next();
});

export const Service =
  mongoose.models.Service || mongoose.model("Service", serviceSchema);
