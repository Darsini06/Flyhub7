import {Regulatory} from "../models/regulatory.js"; // default import

export const regulatoryResolvers = {
  Query: {
    regulatory: async (_, { id }) => {
      const record = await Regulatory.findById(id);
      if (!record) throw new Error("Regulatory record not found");

      return {
        ...record.toObject(),
        id: record._id.toString(),
        title: record.title || "Untitled",
        imagePath: record.imagePath || "N/A",
      };
    },

    regulatoryAll: async () => {
      const records = await Regulatory.find().sort({ createdAt: -1 });
      return records.map((r) => ({
        ...r.toObject(),
        id: r._id.toString(),
        title: r.title || "Untitled",
        imagePath: r.imagePath || "N/A",
      }));
    },
  },

  Mutation: {
    createRegulatory: async (_, { input }) => {
      // Ensure required fields have defaults
      if (!input.title || input.title.trim() === "") input.title = "Untitled";
      if (!input.imagePath || input.imagePath.trim() === "") input.imagePath = "N/A";

      const newRecord = new Regulatory({ ...input });
      await newRecord.save();

      return {
        ...newRecord.toObject(),
        id: newRecord._id.toString(),
      };
    },

    updateRegulatory: async (_, { id, input }) => {
      if (input.title && input.title.trim() === "") input.title = "Untitled";
      if (input.imagePath && input.imagePath.trim() === "") input.imagePath = "N/A";

      const updatedRecord = await Regulatory.findByIdAndUpdate(
        id,
        { ...input },
        { new: true, runValidators: true }
      );

      if (!updatedRecord) throw new Error("Regulatory record not found");

      return {
        ...updatedRecord.toObject(),
        id: updatedRecord._id.toString(),
      };
    },

    deleteRegulatory: async (_, { id }) => {
      const deletedRecord = await Regulatory.findByIdAndDelete(id);
      if (!deletedRecord) throw new Error("Regulatory record not found");

      return {
        ...deletedRecord.toObject(),
        id: deletedRecord._id.toString(),
      };
    },
  },
};