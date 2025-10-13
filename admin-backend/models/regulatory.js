import mongoose from "mongoose";

const { Schema, model } = mongoose;

const regulatorySchema = new Schema(
  {
    title: {
      type: String,
      required: true,
      trim: true,
      default: "Untitled", // default value
    },
    date: {
      type: String, // or Date if needed
      default: null,
    },
    imagePath: {
      type: String,
      required: true,
      trim: true,
      default: "N/A", // default to avoid null
    },
    shortDescription: {
      type: String,
      required: true,
      trim: true,
      default: "No short description",
    },
    fullDescription: {
      type: String,
      required: true,
      trim: true,
      default: "No full description",
    },
  },
  {
    timestamps: true,
  }
);

// Default export
const Regulatory = model("Regulatory", regulatorySchema);
export default Regulatory;
