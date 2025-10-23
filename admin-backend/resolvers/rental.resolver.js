//import { Rental } from "../models/rental.js";
//
//export const rentalResolvers = {
//  Query: {
//    rentals: async () => await Rental.find(),
//    rental: async (_, { id }) => await Rental.findById(id),
//  },
//
//  Mutation: {
//    createRental: async (_, { input }) => {
//      const newRental = new Rental(input);
//      await newRental.save();
//      return newRental;
//    },
//
//    updateRentalStatus: async (_, { id, status }) => {
//      return await Rental.findByIdAndUpdate(
//        id,
//        { status },
//        { new: true }
//      );
//    },
//
//    updateRental: async (_, { id, input }) => {
//      return await Rental.findByIdAndUpdate(
//        id,
//        input,
//        { new: true }
//      );
//    },
//
//    deleteRental: async (_, { id }) => {
//      return await Rental.findByIdAndDelete(id);
//    },
//  },
//};
//import { Rental } from "../models/rental.js";
//import { Seller } from "../models/seller.model.js";
//
//export const rentalResolvers = {
//  Query: {
//    rentals: async () => {
//      try {
//        return await Rental.getWithSellerInfo();
//      } catch (err) {
//        console.error("Error fetching rentals:", err);
//        throw new Error("Failed to fetch rentals");
//      }
//    },
//    rental: async (_, { rentalId }) => {
//      try {
//        const rental = await Rental.findOne({ rentalId });
//        if (!rental) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: rental.sellerId });
//        return {
//          ...rental.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error fetching rental:", err);
//        throw new Error("Failed to fetch rental");
//      }
//    },
//  },
//
//  Mutation: {
//    createRental: async (_, { input }) => {
//      try {
//        const seller = await Seller.findOne({ customId: input.sellerId });
//        if (!seller) throw new Error("Seller not found");
//
//        const newRental = new Rental(input);
//        const saved = await newRental.save();
//
//        return {
//          ...saved.toObject(),
//          sellerInfo: { email: seller.email, phoneNumber: seller.phoneNumber },
//        };
//      } catch (err) {
//        console.error("Error creating rental:", err);
//        throw new Error("Failed to create rental");
//      }
//    },
//
//    updateRentalStatus: async (_, { rentalId, status }) => {
//      try {
//        const updated = await Rental.findOneAndUpdate({ rentalId }, { status }, { new: true });
//        if (!updated) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error updating rental status:", err);
//        throw new Error("Failed to update rental status");
//      }
//    },
//
//    updateRental: async (_, { rentalId, input }) => {
//      try {
//        const updated = await Rental.findOneAndUpdate({ rentalId }, input, { new: true });
//        if (!updated) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error updating rental:", err);
//        throw new Error("Failed to update rental");
//      }
//    },
//
//    deleteRental: async (_, { rentalId }) => {
//      try {
//        const deleted = await Rental.findOneAndDelete({ rentalId });
//        if (!deleted) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: deleted.sellerId });
//        return {
//          ...deleted.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error deleting rental:", err);
//        throw new Error("Failed to delete rental");
//      }
//    },
//  },
////};
//
//import { Rental } from "../models/rental.js";
//import { Seller } from "../models/seller.model.js";
//
//export const rentalResolvers = {
//  Query: {
//    // Get all rentals with seller info
//    rentals: async () => {
//      try {
//        return await Rental.getWithSellerInfo();
//      } catch (error) {
//        console.error("Error fetching rentals:", error);
//        throw new Error("Failed to fetch rentals");
//      }
//    },
//
//    // Get one rental by UIN
//    rental: async (_, { uin }) => {
//      try {
//        const rental = await Rental.findOne({ uin });
//        if (!rental) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: rental.sellerId });
//        return {
//          ...rental.toObject(),
//          sellerInfo: {
//            email: seller?.email || null,
//            phoneNumber: seller?.phoneNumber || null,
//          },
//        };
//      } catch (error) {
//        console.error("Error fetching rental:", error);
//        throw new Error("Failed to fetch rental");
//      }
//    },
//
//    // Get all rejected rentals
//    rejectedRentals: async () => {
//      try {
//        const rentals = await Rental.find({ status: "rejected" });
//        const sellers = await Seller.find();
//
//        return rentals.map((r) => {
//          const s = sellers.find((seller) => seller.customId === r.sellerId);
//          return {
//            ...r.toObject(),
//            sellerInfo: {
//              email: s?.email || null,
//              phoneNumber: s?.phoneNumber || null,
//            },
//          };
//        });
//      } catch (error) {
//        console.error("Error fetching rejected rentals:", error);
//        throw new Error("Failed to fetch rejected rentals");
//      }
//    },
//  },
//
//  Mutation: {
//    // Create a new rental
//    createRental: async (_, { input }) => {
//      try {
//        const { name, brand, location, pricePerHour, pricePerDay, description, image, quantity, sellerId, uin } = input;
//
//        // Check if seller exists
//        const seller = await Seller.findOne({ customId: sellerId });
//        if (!seller) throw new Error(`Seller with ID ${sellerId} not found`);
//
//        // Create new rental
//        const newRental = new Rental({
//          uin,
//          name,
//          brand,
//          location,
//          pricePerHour,
//          pricePerDay,
//          description,
//          image,
//          quantity,
//          status: "pending",
//          sellerId,
//        });
//
//        await newRental.save();
//
//        return {
//          ...newRental.toObject(),
//          sellerInfo: {
//            email: seller.email,
//            phoneNumber: seller.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("❌ Error creating rental:", error);
//        throw new Error("Failed to create rental");
//      }
//    },
//
//    // Update rental fields by UIN
//    updateRental: async (_, { uin, input }) => {
//      try {
//        const updatedRental = await Rental.findOneAndUpdate({ uin }, input, { new: true });
//        if (!updatedRental) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: updatedRental.sellerId });
//        return {
//          ...updatedRental.toObject(),
//          sellerInfo: {
//            email: seller?.email,
//            phoneNumber: seller?.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("Error updating rental:", error);
//        throw new Error("Failed to update rental");
//      }
//    },
//
//    // Update rental status by UIN
//    updateRentalStatus: async (_, { uin, status }) => {
//      try {
//        const updated = await Rental.findOneAndUpdate({ uin }, { status }, { new: true });
//        if (!updated) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: {
//            email: seller?.email,
//            phoneNumber: seller?.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("Error updating rental status:", error);
//        throw new Error("Failed to update rental status");
//      }
//    },
//
//    // Delete rental by UIN
//    deleteRental: async (_, { uin }) => {
//      try {
//        const deleted = await Rental.findOneAndDelete({ uin });
//        if (!deleted) throw new Error("Rental not found");
//
//        const seller = await Seller.findOne({ customId: deleted.sellerId });
//        return {
//          ...deleted.toObject(),
//          sellerInfo: {
//            email: seller?.email,
//            phoneNumber: seller?.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("Error deleting rental:", error);
//        throw new Error("Failed to delete rental");
//      }
//    },
//  },
//};

import { Rental } from "../models/rental.js";
import { Seller } from "../models/seller.model.js";

export const rentalResolvers = {
  Query: {
    rentals: async () => {
      try {
        return await Rental.getWithSellerInfo();
      } catch (error) {
        console.error("Error fetching rentals:", error);
        throw new Error("Failed to fetch rentals: " + error.message);
      }
    },

    rental: async (_, { uin }) => {
      try {
        const rental = await Rental.findOne({ uin });
        if (!rental) throw new Error("Rental not found");

        const seller = await Seller.findOne({ customId: rental.sellerId });
        return {
          ...rental.toObject(),
          sellerInfo: {
            email: seller?.email || null,
            phoneNumber: seller?.phoneNumber || null,
          },
        };
      } catch (error) {
        console.error("Error fetching rental:", error);
        throw new Error("Failed to fetch rental: " + error.message);
      }
    },

    rejectedRentals: async () => {
      try {
        const rentals = await Rental.find({ status: "rejected" });
        const sellers = await Seller.find();

        return rentals.map((r) => {
          const s = sellers.find((seller) => seller.customId === r.sellerId);
          return {
            ...r.toObject(),
            sellerInfo: {
              email: s?.email || null,
              phoneNumber: s?.phoneNumber || null,
            },
          };
        });
      } catch (error) {
        console.error("Error fetching rejected rentals:", error);
        throw new Error("Failed to fetch rejected rentals: " + error.message);
      }
    },
  },

  Mutation: {
    createRental: async (_, { input }) => {
      try {
        const { name, brand, location, pricePerHour, pricePerDay, description, image, quantity, sellerId, uin } = input;

        if (!name || !uin || !sellerId) throw new Error("Missing required fields: name, uin, sellerId");

        // Check if seller exists
        const seller = await Seller.findOne({ customId: sellerId });
        if (!seller) throw new Error(`Seller with ID ${sellerId} not found`);

        // Check for duplicate UIN
        const existingRental = await Rental.findOne({ uin });
        if (existingRental) throw new Error(`Rental with UIN ${uin} already exists`);

        const newRental = new Rental({
          uin,
          name,
          brand,
          location,
          pricePerHour,
          pricePerDay,
          description,
          image,
          quantity: quantity || 1,
          status: "pending",
          sellerId,
        });

        await newRental.save();

        return {
          ...newRental.toObject(),
          sellerInfo: {
            email: seller.email,
            phoneNumber: seller.phoneNumber,
          },
        };
      } catch (error) {
        console.error("❌ Error creating rental:", error);
        throw new Error("Failed to create rental: " + error.message);
      }
    },

    updateRental: async (_, { uin, input }) => {
      try {
        const updatedRental = await Rental.findOneAndUpdate({ uin }, input, { new: true });
        if (!updatedRental) throw new Error("Rental not found");

        const seller = await Seller.findOne({ customId: updatedRental.sellerId });
        return {
          ...updatedRental.toObject(),
          sellerInfo: {
            email: seller?.email,
            phoneNumber: seller?.phoneNumber,
          },
        };
      } catch (error) {
        console.error("Error updating rental:", error);
        throw new Error("Failed to update rental: " + error.message);
      }
    },

    updateRentalStatus: async (_, { uin, status }) => {
      try {
        const updated = await Rental.findOneAndUpdate({ uin }, { status }, { new: true });
        if (!updated) throw new Error("Rental not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        return {
          ...updated.toObject(),
          sellerInfo: {
            email: seller?.email,
            phoneNumber: seller?.phoneNumber,
          },
        };
      } catch (error) {
        console.error("Error updating rental status:", error);
        throw new Error("Failed to update rental status: " + error.message);
      }
    },

    deleteRental: async (_, { uin }) => {
      try {
        const deleted = await Rental.findOneAndDelete({ uin });
        if (!deleted) throw new Error("Rental not found");

        const seller = await Seller.findOne({ customId: deleted.sellerId });
        return {
          ...deleted.toObject(),
          sellerInfo: {
            email: seller?.email,
            phoneNumber: seller?.phoneNumber,
          },
        };
      } catch (error) {
        console.error("Error deleting rental:", error);
        throw new Error("Failed to delete rental: " + error.message);
      }
    },
  },
};

