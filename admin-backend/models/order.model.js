import mongoose from "mongoose";

const orderSchema = new mongoose.Schema({
  orderId: { type: String, unique: true },
  buyer: {
    buyerId: { type: String, required: true }, // now coming from user
    name: String,
    email: String,
    phone: String,
    address: String
  },
  items: [
    {
      productId: { type: String, required: true }, // droneId / partId / accessoryId
      type: { type: String, required: true },
      name: { type: String, required: true },
      price: { type: Number, required: true },
      quantity: { type: Number, required: true }
    }
  ],
  totalAmount: { type: Number, required: true },
  status: { type: String, enum: ["pending","shipped","delivered","canceled","rejected"], default: "pending" },
  payment: {
    method: { type: String, enum: ["UPI","COD"], required: true },
    status: { type: String, enum: ["pending","received","failed"], default: "pending" }
  },
  createdAt: { type: Date, default: Date.now }
});

export const Order = mongoose.models.Order || mongoose.model("Order", orderSchema);
