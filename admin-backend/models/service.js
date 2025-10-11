import mongoose from "mongoose";

const wishlistSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
  addedAt: { type: Date, default: Date.now },
});

const serviceSchema = new mongoose.Schema({
  name: { type: String, required: true },
  specificDrone: { type: String, required: true },
  experience: { type: Number, required: true },
  location: { type: String, required: true },
  description: { type: String },
  price: { type: Number, required: true },
   image: { type: String },
  status: { type: String, default: "pending" }, // ✅ Add this
  wishlist: [wishlistSchema],
});

const Service = mongoose.model("Service", serviceSchema);

export default Service;
