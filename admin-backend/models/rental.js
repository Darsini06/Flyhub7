import mongoose from 'mongoose';

const rentalSchema = new mongoose.Schema(
  {
    name: { type: String, required: true },
    brand: { type: String },
    location: { type: String },
    pricePerHour: { type: Number, required: true },
    pricePerDay: { type: Number, required: true },
    description: { type: String },
    image: { type: String },
    status: { type: String, default: "pending" }, // ✅ added status field
  },
  { timestamps: true }
);

const Rental = mongoose.model('Rental', rentalSchema);
export default Rental;
