import mongoose from "mongoose";
import { Counter } from "./counter.model.js";

const userSchema = new mongoose.Schema(
  {
    buyerId: { type: String, unique: true }, // auto-generated
    name: { type: String, required: true },
    email: { type: String, required: true, unique: true },
    password: { type: String, required: true },
  },
  { timestamps: true }
);

// Pre-save hook to generate buyerId
userSchema.pre("save", async function (next) {
  try {
    if (this.isNew && !this.buyerId) {
      const ret = await Counter.findOneAndUpdate(
        { name: "buyerId" },
        { $inc: { seq: 1 } },
        { new: true, upsert: true }
      );
      this.buyerId = `FLYHUBB${ret.seq}`;
    }
    next();
  } catch (err) {
    next(err);
  }
});

export default mongoose.models.User || mongoose.model("User", userSchema);
