import { HirePilot } from "../models/hirepilots.model.js";
import { Seller } from "../models/seller.model.js";

export const hirePilotResolvers = {
  Query: {
    hirePilots: async () => {
      return await HirePilot.find().populate("sellerId");
    },
    hirePilot: async (_, { id }) => {
      return await HirePilot.findById(id).populate("sellerId");
    },
  },

  Mutation: {
    addHirePilot: async (_, { input }) => {
      const seller = await Seller.findById(input.sellerId);
      if (!seller) throw new Error("Seller not found");

      const certifications = input.certifications.map(file => ({
        filename: file.filename,
        contentType: file.contentType,
        data: Buffer.from(file.data, "base64"),
      }));

      const resume = {
        filename: input.resume.filename,
        contentType: input.resume.contentType,
        data: Buffer.from(input.resume.data, "base64"),
      };

      const newPilot = new HirePilot({
        ...input,
        certifications,
        resume,
      });

      await newPilot.save();
      return newPilot;
    },

    updateHirePilot: async (_, { id, input }) => {
      const certifications = input.certifications?.map(file => ({
        filename: file.filename,
        contentType: file.contentType,
        data: Buffer.from(file.data, "base64"),
      }));

      const resume = input.resume
        ? {
            filename: input.resume.filename,
            contentType: input.resume.contentType,
            data: Buffer.from(input.resume.data, "base64"),
          }
        : undefined;

      const updatedPilot = await HirePilot.findByIdAndUpdate(
        id,
        {
          ...input,
          ...(certifications && { certifications }),
          ...(resume && { resume }),
        },
        { new: true }
      );

      if (!updatedPilot) throw new Error("Pilot not found");
      return updatedPilot;
    },

    deleteHirePilot: async (_, { id }) => {
      const deletedPilot = await HirePilot.findByIdAndDelete(id);
      if (!deletedPilot) throw new Error("Pilot not found");
      return deletedPilot;
    },
  },
};
