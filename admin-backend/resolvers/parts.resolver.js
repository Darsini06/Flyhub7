import { Part } from "../models/Parts.js";
import { Seller } from "../models/seller.model.js";
import { sendSellerStatusMail } from "../utils/emailService.js";
export const partResolvers = {
  Query: {
    // Fetch all parts
    parts: async () => {
      try {
        const allParts = await Part.find(); // get all parts
        const partsWithSeller = await Promise.all(
          allParts.map(async (part) => {
            const seller = await Seller.findOne({ customId: part.sellerId });
            return {
              ...part.toObject(),
              sellerInfo: seller
                ? { email: seller.email, phoneNumber: seller.phoneNumber }
                : null,
            };
          })
        );
        return partsWithSeller;
      } catch (err) {
        console.error("Error fetching parts:", err);
        return [];
      }
    },

    // ✅ Approved parts for a seller
    approvedParts: async (_, { sellerId }) => {
      return Part.find({ sellerId, status: "approved" });
    },

    // ✅ Pending parts for a seller
    pendingParts: async (_, { sellerId }) => {
      return Part.find({ sellerId, status: "pending" });
    },

    // ✅ Rejected parts for a seller
    rejectedParts: async (_, { sellerId }) => {
      return Part.find({ sellerId, status: "rejected" });
    },

    // Fetch single part by partId
    part: async (_, { partId }) => {
      const part = await Part.findOne({ partId });
      if (!part) return null;
      const seller = await Seller.findOne({ customId: part.sellerId });
      return {
        ...part.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },
  },

  Mutation: {
    // Create new part
    createPart: async (_, { input }) => {
      const newPart = new Part({ ...input, status: "pending" });
      const saved = await newPart.save();
      const seller = await Seller.findOne({ customId: saved.sellerId });
      return {
        ...saved.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },

    // Update part details
    updatePart: async (_, { partId, input }) => {
      const updated = await Part.findOneAndUpdate({ partId }, input, { new: true });
      if (!updated) throw new Error("Part not found");
      const seller = await Seller.findOne({ customId: updated.sellerId });
      return {
        ...updated.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },

    // Update status by partId
//    updatePartStatus: async (_, { partId, status }) => {
//      const updated = await Part.findOneAndUpdate({ partId }, { status }, { new: true });
//      if (!updated) throw new Error("Part not found");
//      const seller = await Seller.findOne({ customId: updated.sellerId });
//      return {
//        ...updated.toObject(),
//        sellerInfo: seller
//          ? { email: seller.email, phoneNumber: seller.phoneNumber }
//          : null,
//      };
//    },
updatePartStatus: async (_, { partId, status }) => {
      try {
        const updated = await Part.findOneAndUpdate(
          { partId },
          { status },
          { new: true }
        );
        if (!updated) throw new Error("Parts not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        if (seller && seller.email) {
          await sendSellerStatusMail({
            to: seller.email,
            productType: "parts",
            productName: updated.name,
            status,
          });
        }

        return {
          ...updated.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error updating part status:", err);
        throw new Error("Failed to update part status");
      }
    },


    // Delete part
    deletePart: async (_, { partId }) => {
      const deleted = await Part.findOneAndDelete({ partId });
      if (!deleted) throw new Error("Part not found");
      const seller = await Seller.findOne({ customId: deleted.sellerId });
      return {
        ...deleted.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },
  },
};

