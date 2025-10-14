import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

// Drone Schema
const droneSchema = new mongoose.Schema({
  droneId: { type: String, unique: true },
  name: { type: String, required: true },
  brand: { type: String, required: true },
  uin: { type: String },
  price: { type: Number, required: true },
  description: { type: String, required: true },
  image: { type: String },
  status: { type: String, default: "pending" },
  quantity: { type: Number, default: 1 },
  wishlist: [
    {
      userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
      addedAt: { type: Date, default: Date.now }
    }
  ],
  sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller" }
}, { timestamps: true });

// Pre-save: generate droneId per seller
droneSchema.pre("save", async function(next) {
  try {
    if (this.isNew && !this.droneId && this.sellerId) {
      const seller = await Seller.findById(this.sellerId);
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

export const Drone = mongoose.models.Drone || mongoose.model("Drone", droneSchema);
