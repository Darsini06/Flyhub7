//import { Accessory } from "../models/Accessories.js";
//import { Seller } from "../models/seller.model.js";
//
//export const accessoryResolvers = {
//  Query: {
//    // Get all accessories
//    accessories: async () => {
//      const accessories = await Accessory.find();
//      return Promise.all(
//        accessories.map(async (a) => {
//          const seller = await Seller.findOne({ customId: a.sellerId });
//          return {
//            ...a.toObject(),
//            sellerInfo: seller
//              ? { email: seller.email, phoneNumber: seller.phoneNumber }
//              : null,
//          };
//        })
//      );
//    },
//
//    // Get single accessory by accessoryId
//    accessory: async (_, { accessoryId }) => {
//      const a = await Accessory.findOne({ accessoryId });
//      if (!a) throw new Error("Accessory not found");
//
//      const seller = await Seller.findOne({ customId: a.sellerId });
//      return {
//        ...a.toObject(),
//        sellerInfo: seller
//          ? { email: seller.email, phoneNumber: seller.phoneNumber }
//          : null,
//      };
//    },
//
//    // Get all rejected accessories
//    rejectedAccessories: async () => {
//      const accessories = await Accessory.find({ status: "rejected" });
//      return Promise.all(
//        accessories.map(async (a) => {
//          const seller = await Seller.findOne({ customId: a.sellerId });
//          return {
//            ...a.toObject(),
//            sellerInfo: seller
//              ? { email: seller.email, phoneNumber: seller.phoneNumber }
//              : null,
//          };
//        })
//      );
//    },
//  },
//
//  Mutation: {
//    // Create a new accessory
//    createAccessory: async (_, { input }) => {
//      try {
//        const seller = await Seller.findOne({ customId: input.sellerId });
//        if (!seller) throw new Error("Seller not found");
//
//        const newAccessory = new Accessory({
//          name: input.name,
//          brand: input.brand,
//          category: input.category,
//          price: input.price,
//          description: input.description,
//          image: input.image,
//          quantity: input.quantity || 1,
//          status: "pending",
//          sellerId: input.sellerId,
//        });
//
//        const savedAccessory = await newAccessory.save();
//
//        return {
//          ...savedAccessory.toObject(),
//          sellerInfo: {
//            email: seller.email,
//            phoneNumber: seller.phoneNumber,
//          },
//        };
//      } catch (err) {
//        console.error("Error creating accessory:", err);
//        throw new Error("Failed to create accessory: " + err.message);
//      }
//    },
//
//    // Update accessory by accessoryId
//    updateAccessory: async (_, { accessoryId, input }) => {
//      try {
//        const updated = await Accessory.findOneAndUpdate(
//          { accessoryId },
//          input,
//          { new: true }
//        );
//        if (!updated) throw new Error("Accessory not found");
//
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: seller
//            ? { email: seller.email, phoneNumber: seller.phoneNumber }
//            : null,
//        };
//      } catch (err) {
//        console.error("Error updating accessory:", err);
//        throw new Error("Failed to update accessory");
//      }
//    },
//
//    // Update accessory status
//    updateAccessoryStatus: async (_, { accessoryId, status }) => {
//      try {
//        const updated = await Accessory.findOneAndUpdate(
//          { accessoryId },
//          { status },
//          { new: true }
//        );
//        if (!updated) throw new Error("Accessory not found");
//
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: seller
//            ? { email: seller.email, phoneNumber: seller.phoneNumber }
//            : null,
//        };
//      } catch (err) {
//        console.error("Error updating accessory status:", err);
//        throw new Error("Failed to update accessory status");
//      }
//    },
//
//    // Delete accessory
//    deleteAccessory: async (_, { accessoryId }) => {
//      try {
//        const deleted = await Accessory.findOneAndDelete({ accessoryId });
//        if (!deleted) throw new Error("Accessory not found");
//
//        const seller = await Seller.findOne({ customId: deleted.sellerId });
//        return {
//          ...deleted.toObject(),
//          sellerInfo: seller
//            ? { email: seller.email, phoneNumber: seller.phoneNumber }
//            : null,
//        };
//      } catch (err) {
//        console.error("Error deleting accessory:", err);
//        throw new Error("Failed to delete accessory");
//      }
//    },
//  },
//};
import { Accessory } from "../models/Accessories.js";
import { Seller } from "../models/seller.model.js";

export const accessoryResolvers = {
  Query: {
    // Get all accessories
    accessories: async () => {
      const accessories = await Accessory.find();
      return Promise.all(
        accessories.map(async (a) => {
          const seller = await Seller.findOne({ customId: a.sellerId });
          return {
            ...a.toObject(),
            sellerInfo: seller
              ? { email: seller.email, phoneNumber: seller.phoneNumber }
              : null,
          };
        })
      );
    },

    // Get single accessory by accessoryId
    accessory: async (_, { accessoryId }) => {
      const a = await Accessory.findOne({ accessoryId });
      if (!a) throw new Error("Accessory not found");

      const seller = await Seller.findOne({ customId: a.sellerId });
      return {
        ...a.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },

    // Get all rejected accessories
    rejectedAccessories: async () => {
      const accessories = await Accessory.find({ status: "rejected" });
      return Promise.all(
        accessories.map(async (a) => {
          const seller = await Seller.findOne({ customId: a.sellerId });
          return {
            ...a.toObject(),
            sellerInfo: seller
              ? { email: seller.email, phoneNumber: seller.phoneNumber }
              : null,
          };
        })
      );
    },

    // ✅ Get all approved accessories for a seller
    approvedAccessories: async (_, { sellerId }) => {
      const accessories = await Accessory.find({ sellerId, status: "approved" });
      return Promise.all(
        accessories.map(async (a) => {
          const seller = await Seller.findOne({ customId: a.sellerId });
          return {
            ...a.toObject(),
            sellerInfo: seller
              ? { email: seller.email, phoneNumber: seller.phoneNumber }
              : null,
          };
        })
      );
    },

    // ✅ Get all pending accessories for a seller
    pendingAccessories: async (_, { sellerId }) => {
      const accessories = await Accessory.find({ sellerId, status: "pending" });
      return Promise.all(
        accessories.map(async (a) => {
          const seller = await Seller.findOne({ customId: a.sellerId });
          return {
            ...a.toObject(),
            sellerInfo: seller
              ? { email: seller.email, phoneNumber: seller.phoneNumber }
              : null,
          };
        })
      );
    },
  },

  Mutation: {
    // Create a new accessory
    createAccessory: async (_, { input }) => {
      try {
        const seller = await Seller.findOne({ customId: input.sellerId });
        if (!seller) throw new Error("Seller not found");

        const newAccessory = new Accessory({
          name: input.name,
          brand: input.brand,
          category: input.category,
          price: input.price,
          description: input.description,
          image: input.image,
          quantity: input.quantity || 1,
          status: "pending",
          sellerId: input.sellerId,
        });

        const savedAccessory = await newAccessory.save();

        return {
          ...savedAccessory.toObject(),
          sellerInfo: {
            email: seller.email,
            phoneNumber: seller.phoneNumber,
          },
        };
      } catch (err) {
        console.error("Error creating accessory:", err);
        throw new Error("Failed to create accessory: " + err.message);
      }
    },

    // Update accessory by accessoryId
    updateAccessory: async (_, { accessoryId, input }) => {
      try {
        const updated = await Accessory.findOneAndUpdate(
          { accessoryId },
          input,
          { new: true }
        );
        if (!updated) throw new Error("Accessory not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        return {
          ...updated.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error updating accessory:", err);
        throw new Error("Failed to update accessory");
      }
    },

    // Update accessory status
    updateAccessoryStatus: async (_, { accessoryId, status }) => {
      try {
        const updated = await Accessory.findOneAndUpdate(
          { accessoryId },
          { status },
          { new: true }
        );
        if (!updated) throw new Error("Accessory not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        return {
          ...updated.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error updating accessory status:", err);
        throw new Error("Failed to update accessory status");
      }
    },

    // Delete accessory
    deleteAccessory: async (_, { accessoryId }) => {
      try {
        const deleted = await Accessory.findOneAndDelete({ accessoryId });
        if (!deleted) throw new Error("Accessory not found");

        const seller = await Seller.findOne({ customId: deleted.sellerId });
        return {
          ...deleted.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error deleting accessory:", err);
        throw new Error("Failed to delete accessory");
      }
    },
  },
};

