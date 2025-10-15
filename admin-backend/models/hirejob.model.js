import mongoose from "mongoose";

const hireJobSchema = new mongoose.Schema(
  {
    customId: { type: String, required: true, unique: true },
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
    status: {
      type: String,
      default: "pending",
    },
  },
  { timestamps: true }
);

export default mongoose.model("HireJob", hireJobSchema);
