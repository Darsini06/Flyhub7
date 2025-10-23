import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

const certificationSchema = new mongoose.Schema({
  filename: { type: String, required: true },
  contentType: { type: String, required: true },
  data: { type: Buffer, required: true },
});

const fileSchema = new mongoose.Schema({
  filename: { type: String, required: true },
  contentType: { type: String, required: true },
  data: { type: Buffer, required: true },
});

const hirePilotSchema = new mongoose.Schema(
  {
    pilotId: { type: String, unique: true },
    sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
    pilotName: { type: String, required: true },
    availability: { type: Boolean, default: true },
    specification: { type: String },
    price: {
      perHour: { type: Number, required: true },
      perDay: { type: Number, required: true },
    },
    certifications: [certificationSchema],
    resume: fileSchema,
    description: { type: String },
    email: { type: String, required: true },
    phoneNumber: { type: String, required: true },
  },
  { timestamps: true }
);

// Pre-save hook to generate pilotId like SELLERP001
hirePilotSchema.pre("save", async function (next) {
  if (this.isNew && !this.pilotId && this.sellerId) {
    const seller = await Seller.findById(this.sellerId);
    if (!seller) throw new Error("Seller not found");

    const count = await mongoose.models.HirePilot.countDocuments({ sellerId: this.sellerId });
    const number = String(count + 1).padStart(3, "0");
    this.pilotId = `${seller.customId}P${number}`;
  }
  next();
});

export const HirePilot =
  mongoose.models.HirePilot || mongoose.model("HirePilot", hirePilotSchema);
