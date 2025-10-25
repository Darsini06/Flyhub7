// resolvers/HirePilots.resolver.js

import mongoose from "mongoose";
import HirePilot from "../models/HirePilots.model.js";
import { Seller } from "../models/seller.model.js";

// 🧩 Aggregation pipeline for fetching with seller details
const baseLookup = [
  {
    $lookup: {
      from: "sellers",
      localField: "sellerId",
      foreignField: "customId",
      as: "sellerDetails",
    },
  },
  { $unwind: { path: "$sellerDetails", preserveNullAndEmptyArrays: true } },
  {
    $project: {
      id: { $toString: "$_id" }, // ✅ FIX: Convert _id to string and map to id
      _id: 1,
      pilotId: 1,
      pilotName: 1,
      pilotCompany: 1,
      location: 1,
      availability: 1,
      specification: 1,
      price: 1,
      certifications: 1,
      resume: 1,
      description: 1,
      email: 1,
      phoneNumber: 1,
      status: 1,
      sellerId: 1,
      seller: {
        customId: "$sellerDetails.customId",
        name: "$sellerDetails.name",
        email: "$sellerDetails.email",
        phoneNumber: "$sellerDetails.phoneNumber",
      },
    },
  },
];

const hirePilotResolvers = {
  Query: {
    // ✅ Get all pilots with seller info
    hirePilots: async () => {
      try {
        return await HirePilot.aggregate(baseLookup);
      } catch (error) {
        console.error("❌ Error fetching pilots:", error);
        throw new Error("Failed to fetch pilots");
      }
    },

    // ✅ Get one pilot by pilotId
    hirePilot: async (_, { pilotId }) => {
      try {
        const result = await HirePilot.aggregate([
          { $match: { pilotId } },
          ...baseLookup,
        ]);
        return result[0] || null;
      } catch (error) {
        console.error("❌ Error fetching pilot:", error);
        throw new Error("Failed to fetch pilot");
      }
    },

    // ✅ Get pilots by sellerId
    hirePilotsBySeller: async (_, { sellerId }) => {
      try {
        const result = await HirePilot.aggregate([
          { $match: { sellerId } },
          ...baseLookup,
        ]);
        return result;
      } catch (error) {
        console.error("❌ Error fetching pilots by seller:", error);
        throw new Error("Failed to fetch pilots by seller");
      }
    },

    // ✅ GET APPROVED PILOTS
    approvedHirePilots: async () => {
      try {
        const result = await HirePilot.aggregate([
          { $match: { status: "approved" } },
          ...baseLookup,
        ]);
        console.log(`✅ Found ${result.length} approved pilots`);
        return result;
      } catch (error) {
        console.error("❌ Error fetching approved pilots:", error);
        throw new Error("Failed to fetch approved pilots");
      }
    },

    // ✅ GET PENDING PILOTS
    pendingHirePilots: async () => {
      try {
        const result = await HirePilot.aggregate([
          { $match: { status: "pending" } },
          ...baseLookup,
        ]);
        console.log(`✅ Found ${result.length} pending pilots`);
        return result;
      } catch (error) {
        console.error("❌ Error fetching pending pilots:", error);
        throw new Error("Failed to fetch pending pilots");
      }
    },

    // ✅ GET REJECTED PILOTS
    rejectedHirePilots: async () => {
      try {
        const result = await HirePilot.aggregate([
          { $match: { status: "rejected" } },
          ...baseLookup,
        ]);
        console.log(`✅ Found ${result.length} rejected pilots`);
        return result;
      } catch (error) {
        console.error("❌ Error fetching rejected pilots:", error);
        throw new Error("Failed to fetch rejected pilots");
      }
    },

    // ✅ GET PILOTS BY STATUS (GENERIC)
    hirePilotsByStatus: async (_, { status }) => {
      const validStatuses = ["pending", "approved", "rejected"];
      if (!validStatuses.includes(status.toLowerCase())) {
        throw new Error(
          `Invalid status. Must be one of: ${validStatuses.join(", ")}`
        );
      }

      try {
        const result = await HirePilot.aggregate([
          { $match: { status: status.toLowerCase() } },
          ...baseLookup,
        ]);
        return result;
      } catch (error) {
        console.error("❌ Error fetching pilots by status:", error);
        throw new Error("Failed to fetch pilots by status");
      }
    },
  },

  Mutation: {
    // ✅ Create new pilot
    addHirePilot: async (_, { input }) => {
      try {
        const seller = await Seller.findOne({ customId: input.sellerId });
        if (!seller)
          throw new Error("Seller not found with the provided sellerId");

        const newPilot = new HirePilot({
          ...input,
          status: "pending",
        });

        await newPilot.save();
        console.log(`✅ Created new pilot: ${newPilot._id}`);

        const result = await HirePilot.aggregate([
          { $match: { _id: newPilot._id } },
          ...baseLookup,
        ]);

        return result[0];
      } catch (error) {
        console.error("❌ Error creating pilot:", error);
        throw new Error("Failed to create pilot: " + error.message);
      }
    },

    // ✅ Update existing pilot
    updateHirePilot: async (_, { pilotId, input }) => {
      try {
        if (input.sellerId) {
          const seller = await Seller.findOne({ customId: input.sellerId });
          if (!seller)
            throw new Error("Seller not found with the provided sellerId");
        }

        const updated = await HirePilot.findOneAndUpdate(
          { pilotId },
          input,
          { new: true }
        );

        if (!updated) throw new Error("Pilot not found");

        const result = await HirePilot.aggregate([
          { $match: { pilotId } },
          ...baseLookup,
        ]);

        return result[0];
      } catch (error) {
        console.error("❌ Error updating pilot:", error);
        throw new Error("Failed to update pilot: " + error.message);
      }
    },

    // ✅ Delete pilot
    deleteHirePilot: async (_, { pilotId }) => {
      try {
        const deleted = await HirePilot.findOneAndDelete({ pilotId });
        if (!deleted) throw new Error("Pilot not found");
        console.log(`✅ Deleted pilot: ${pilotId}`);

        // ✅ Return with proper id mapping
        return {
          id: deleted._id.toString(),
          ...deleted.toObject(),
        };
      } catch (error) {
        console.error("❌ Error deleting pilot:", error);
        throw new Error("Failed to delete pilot: " + error.message);
      }
    },

    // ✅ UPDATE STATUS ONLY
    updateHirePilotStatus: async (_, { pilotId, status }) => {
      const validStatuses = ["pending", "approved", "rejected"];
      if (!validStatuses.includes(status.toLowerCase())) {
        throw new Error(
          `Invalid status. Must be one of: ${validStatuses.join(", ")}`
        );
      }

      try {
        const updated = await HirePilot.findOneAndUpdate(
          { pilotId },
          { status: status.toLowerCase() },
          { new: true }
        );

        if (!updated) throw new Error(`Pilot with ID ${pilotId} not found`);

        const result = await HirePilot.aggregate([
          { $match: { pilotId } },
          ...baseLookup,
        ]);

        console.log(`✅ Updated pilot ${pilotId} status to ${status}`);
        return result[0];
      } catch (error) {
        console.error("❌ Error updating pilot status:", error);
        throw new Error("Failed to update pilot status: " + error.message);
      }
    },
  },
};

export default hirePilotResolvers;