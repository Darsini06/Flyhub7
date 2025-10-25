//import { Rental } from "../models/rental.js";
//import { Seller } from "../models/seller.model.js";
//
//export const rentalResolvers = {
//  Query: {
//    rentals: async () => {
//      try {
//        return await Rental.getWithSellerInfo();
//      } catch (error) {
//        console.error("Error fetching rentals:", error);
//        throw new Error("Failed to fetch rentals: " + error.message);
//      }
//    },
//
//    rental: async (_, { rentalId }) => {
//      try {
//        const rental = await Rental.findOne({ rentalId });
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
//        throw new Error("Failed to fetch rental: " + error.message);
//      }
//    },
//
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
//        throw new Error("Failed to fetch rejected rentals: " + error.message);
//      }
//    },
//  },
//
//  Mutation: {
//    createRental: async (_, { input }) => {
//      try {
//        const { name, brand, location, pricePerHour, pricePerDay, description, image, quantity, sellerId } = input;
//
//        if (!name || !sellerId) throw new Error("Missing required fields: name, sellerId");
//
//        const seller = await Seller.findOne({ customId: sellerId });
//        if (!seller) throw new Error(`Seller with ID ${sellerId} not found`);
//
//        const newRental = new Rental({
//          name,
//          brand,
//          location,
//          pricePerHour,
//          pricePerDay,
//          description,
//          image,
//          quantity: quantity || 1,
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
//        throw new Error("Failed to create rental: " + error.message);
//      }
//    },
//
//    updateRental: async (_, { rentalId, input }) => {
//      try {
//        const updatedRental = await Rental.findOneAndUpdate({ rentalId }, input, { new: true });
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
//        throw new Error("Failed to update rental: " + error.message);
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
//          sellerInfo: {
//            email: seller?.email,
//            phoneNumber: seller?.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("Error updating rental status:", error);
//        throw new Error("Failed to update rental status: " + error.message);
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
//          sellerInfo: {
//            email: seller?.email,
//            phoneNumber: seller?.phoneNumber,
//          },
//        };
//      } catch (error) {
//        console.error("Error deleting rental:", error);
//        throw new Error("Failed to delete rental: " + error.message);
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

    rental: async (_, { rentalId }) => {
      try {
        const rental = await Rental.findOne({ rentalId });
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

    // ✅ Approved rentals for a seller
    approvedRentals: async (_, { sellerId }) => {
      return Rental.find({ sellerId, status: "approved" });
    },

    // ✅ Pending rentals for a seller
    pendingRentals: async (_, { sellerId }) => {
      return Rental.find({ sellerId, status: "pending" });
    },

    // ✅ Rejected rentals for a seller
    rejectedRentals: async (_, { sellerId }) => {
      return Rental.find({ sellerId, status: "rejected" });
    },
  },

  Mutation: {
    createRental: async (_, { input }) => {
      try {
        const {
          name,
          brand,
          location,
          pricePerHour,
          pricePerDay,
          description,
          image,
          quantity,
          sellerId,
        } = input;

        if (!name || !sellerId)
          throw new Error("Missing required fields: name, sellerId");

        const seller = await Seller.findOne({ customId: sellerId });
        if (!seller) throw new Error(`Seller with ID ${sellerId} not found`);

        const newRental = new Rental({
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

    updateRental: async (_, { rentalId, input }) => {
      try {
        const updatedRental = await Rental.findOneAndUpdate(
          { rentalId },
          input,
          { new: true }
        );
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

    updateRentalStatus: async (_, { rentalId, status }) => {
      try {
        const updated = await Rental.findOneAndUpdate(
          { rentalId },
          { status },
          { new: true }
        );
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

    deleteRental: async (_, { rentalId }) => {
      try {
        const deleted = await Rental.findOneAndDelete({ rentalId });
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
