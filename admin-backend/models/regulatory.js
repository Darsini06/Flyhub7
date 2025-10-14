import mongoose from 'mongoose';

const ProductSubSchema = new mongoose.Schema({
  productId: { type: String, required: true },
  name: { type: String, required: true },
  quantity: { type: Number, required: true },
  price: { type: Number, required: true }
}, { _id: false });

const BuyerSubSchema = new mongoose.Schema({
  id: { type: String },
  name: { type: String },
  email: { type: String },
  phoneNumber: { type: String }
}, { _id: false });

const PaymentSubSchema = new mongoose.Schema({
  mode: { type: String, enum: ['COD', 'ONLINE', 'WALLET', 'UPI'], default: 'COD' },
  status: { type: String, enum: ['PENDING', 'SUCCESS', 'FAILED', 'REFUNDED'], default: 'PENDING' },
  transactionId: { type: String, default: null }
}, { _id: false });

const OrderSchema = new mongoose.Schema({
  orderId: { type: String, unique: true, required: true },
  buyer: { type: BuyerSubSchema, required: true },
  products: { type: [ProductSubSchema], required: true },
  totalAmount: { type: Number, required: true },
  status: { type: String, enum: ['PENDING', 'CONFIRMED', 'SHIPPED', 'DELIVERED', 'CANCELLED'], default: 'PENDING' },
  shippingAddress: { type: String, required: true },
  payment: { type: PaymentSubSchema, required: true },
  orderDate: { type: Date, default: Date.now },
  updatedAt: { type: Date, default: Date.now }
}, { timestamps: true });

export const Order = mongoose.models.Order || mongoose.model('Order', OrderSchema);