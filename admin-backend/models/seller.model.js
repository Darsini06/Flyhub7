import mongoose from 'mongoose';
import { type } from 'os';

const SellerSchema = new mongoose.Schema({
  id: { type:String, unique: true, required: true },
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
  companyPan:{type: String},
  bankName:{type: String},
  name:{type: String},
  status: { type: String, enum: ['pending', 'approved', 'rejected'], default: 'pending' },
  Drones: [{ type: mongoose.Schema.Types.ObjectId, ref: 'drone' }]
}, { timestamps: true });

export const Seller = mongoose.model('seller', SellerSchema);