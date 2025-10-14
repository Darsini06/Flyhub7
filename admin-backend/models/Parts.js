import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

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

const partSchema = new mongoose.Schema({
  partId: { type: String, unique: true },
  name: { type: String, required: true },
  brand: { type: String, required: true },
  price: { type: Number, required: true },
  description: { type: String, required: true },
  image: { type: String },
  quantity: { type: Number, default: 1 },
  status: { type: String, default: "pending" },
  sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
  sellerCustomId: { type: String }
}, { timestamps: true });

partSchema.pre("save", async function (next) {
  if (this.isNew && !this.partId) {
    const seller = await Seller.findById(this.sellerId);
    if (!seller) throw new Error("Seller not found");

    const prefix = seller.customId + "P";
    const nextSeq = await getNextSequence(prefix);
    this.partId = prefix + String(nextSeq).padStart(4, "0");
    this.sellerCustomId = seller.customId;
  }
  next();
});

export default mongoose.model("Part", partSchema);
