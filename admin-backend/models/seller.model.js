import mongoose from "mongoose";
import { Counter } from "./counter.model.js";

// Seller Schema
const SellerSchema = new mongoose.Schema({
  customId: { type: String, unique: true, sparse: true },
  companyName: { type: String, required: true },
  PANnumber: { type: String, required: true },
  gstNumber: { type: String },
  address: { type: String, required: true },
  bankIFCnumber: { type: String },
  bankAccountNumber: { type: String },
  authorized: { type: String },
  email: { type: String, required: true },
  phoneNumber: { type: String, required: true },
  shippingAddresses: { type: [String], default: [] },
  pickupAddresses: { type: [String], default: [] },
  companyPan: { type: String },
  bankName: { type: String },
  name: { type: String },
  status: { type: String, enum: ["pending", "approved", "rejected"], default: "pending" },
  Drones: [{ type: mongoose.Schema.Types.ObjectId, ref: "Drone" }]
}, { timestamps: true });

// Counter for atomic increments
//const counterSchema = new mongoose.Schema({ _id: String, seq: { type: Number, default: 0 } });
//const Counter = mongoose.models.Counter || mongoose.model("Counter", counterSchema);

async function getNextSequence(prefix) {
  const ret = await Counter.findByIdAndUpdate(
    prefix,
    { $inc: { seq: 1 } },
    { new: true, upsert: true }
  ).lean();
  return ret.seq;
}

// Pre-save: generate customId
SellerSchema.pre("save", async function(next) {
  try {
    if (this.isNew && !this.customId) {
      const prefix = "FLYHUBS";
      const nextSeq = await getNextSequence(prefix);
      this.customId = `${prefix}${String(nextSeq).padStart(4, "0")}`;
    }
    next();
  } catch (err) {
    next(err);
  }
});

export const Seller = mongoose.models.Seller || mongoose.model("Seller", SellerSchema);

// Helper to generate next customId manually
export async function generateSellerCustomId() {
  const prefix = "FLYHUBS";
  const nextSeq = await getNextSequence(prefix);
  return `${prefix}${String(nextSeq).padStart(4, "0")}`;
}
