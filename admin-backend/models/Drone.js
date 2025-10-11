import mongoose from "mongoose";

const droneSchema = new mongoose.Schema({
  droneId: { type: String, unique: true },  // Custom ID: FLYHUBD01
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
      addedAt: { type: Date, default: Date.now },
    },
  ],

  sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller" }, // Seller assigned after approval
}, { timestamps: true });

export default mongoose.model("Drone", droneSchema);
