import mongoose from "mongoose";
import { Seller } from "./seller.model.js";

const hireJobSchema = new mongoose.Schema(
  {
    jobId: { type: String }, // not unique, will store generated ID
    jobName: { type: String, required: true },
    companyName: { type: String, required: true },
    jobType: String,
    experience: String,
    location: String,
    salary: String,
    description: String,
    requirement: String,
    email: String,
    phoneNumber: String,
    status: { type: String, default: "pending" },
    sellerId: { type: mongoose.Schema.Types.ObjectId, ref: "Seller", required: true },
  },
  { timestamps: true }
);

// Compound index to ensure unique jobId per seller (optional but safe)
hireJobSchema.index({ sellerId: 1, jobId: 1 }, { unique: true });

// Pre-save hook to generate jobId automatically: seller.customId + "J" + number
hireJobSchema.pre("save", async function (next) {
  try {
    if (this.isNew && !this.jobId && this.sellerId) {
      const seller = await Seller.findById(this.sellerId);
      if (!seller) throw new Error("Seller not found");

      const count = await mongoose.models.HireJob.countDocuments({
        sellerId: this.sellerId,
      });

      const jobNumber = String(count + 1).padStart(3, "0");
      this.jobId = `${seller.customId}J${jobNumber}`; // ✅ consistent naming
    }
    next();
  } catch (err) {
    next(err);
  }
});

export const HireJob =
  mongoose.models.HireJob || mongoose.model("HireJob", hireJobSchema);
