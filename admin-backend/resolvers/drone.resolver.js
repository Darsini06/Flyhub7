//import { Drone } from "../models/Drone.js";
//import { Seller } from "../models/seller.model.js";
//
//export const droneResolvers = {
//  Query: {
//    // Get all drones with seller info
//    drones: async () => {
//      try {
//        const drones = await Drone.aggregate([
//          {
//            $lookup: {
//              from: "sellers",
//              localField: "sellerId",
//              foreignField: "customId",
//              as: "sellerInfo",
//            },
//          },
//          { $unwind: "$sellerInfo" },
//          {
//            $project: {
//              droneId: 1,
//              name: 1,
//              brand: 1,
//              uin: 1,
//              price: 1,
//              description: 1,
//              image: 1,
//              status: 1,
//              wishlist: 1,
//              sellerId: 1,
//              "sellerInfo.email": 1,
//              "sellerInfo.phoneNumber": 1,
//            },
//          },
//        ]);
//        return drones;
//      } catch (err) {
//        console.error("Error fetching drones:", err);
//        throw new Error("Failed to fetch drones");
//      }
//    },
//
//    // Get rejected drones with seller info
//    rejectedDrones: async () => {
//      try {
//        const rejected = await Drone.aggregate([
//          { $match: { status: "rejected" } },
//          {
//            $lookup: {
//              from: "sellers",
//              localField: "sellerId",
//              foreignField: "customId",
//              as: "sellerInfo",
//            },
//          },
//          { $unwind: "$sellerInfo" },
//          {
//            $project: {
//              droneId: 1,
//              name: 1,
//              brand: 1,
//              uin: 1,
//              price: 1,
//              description: 1,
//              image: 1,
//              status: 1,
//              wishlist: 1,
//              sellerId: 1,
//              "sellerInfo.email": 1,
//              "sellerInfo.phoneNumber": 1,
//            },
//          },
//        ]);
//        return rejected;
//      } catch (err) {
//        console.error("Error fetching rejected drones:", err);
//        throw new Error("Failed to fetch rejected drones");
//      }
//    },
//  },
//Query: {
//  // Approved drones for a seller
//  approvedDrones: async (_, { sellerId }) => {
//    return Drone.find({ sellerId, status: "approved" });
//  },
//
//  // Pending drones for a seller
//  pendingDrones: async (_, { sellerId }) => {
//    return Drone.find({ sellerId, status: "pending" });
//  },
//
//  // Rejected drones for a seller
//  rejectedDrones: async (_, { sellerId }) => {
//    return Drone.find({ sellerId, status: "rejected" });
//  },
//}
//
//  Mutation: {
//    // Create a new drone
//    createDrone: async (_, { input }) => {
//      try {
//        const seller = await Seller.findOne({ customId: input.sellerId });
//        if (!seller) throw new Error("Seller not found");
//
//        const newDrone = new Drone({
//          droneId: input.droneId,
//          name: input.name,
//          brand: input.brand,
//          uin: input.uin,
//          price: input.price,
//          description: input.description,
//          image: input.image,
//          status: "pending",
//          sellerId: input.sellerId,
//        });
//
//        const savedDrone = await newDrone.save();
//
//        return {
//          ...savedDrone.toObject(),
//          sellerInfo: {
//            email: seller.email,
//            phoneNumber: seller.phoneNumber,
//          },
//        };
//      } catch (err) {
//        console.error("Error creating drone:", err);
//        throw new Error("Failed to create drone: " + err.message);
//      }
//    },
//
//    // Update drone status by UIN
//    updateDroneStatus: async (_, { uin, status }) => {
//      try {
//        const updated = await Drone.findOneAndUpdate({ uin }, { status }, { new: true });
//        if (!updated) throw new Error("Drone not found");
//        const seller = await Seller.findOne({ customId: updated.sellerId });
//        return {
//          ...updated.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error updating drone status:", err);
//        throw new Error("Failed to update drone status");
//      }
//    },
//
//    // Delete drone by UIN
//    deleteDrone: async (_, { uin }) => {
//      try {
//        const deleted = await Drone.findOneAndDelete({ uin });
//        if (!deleted) throw new Error("Drone not found");
//        const seller = await Seller.findOne({ customId: deleted.sellerId });
//        return {
//          ...deleted.toObject(),
//          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//        };
//      } catch (err) {
//        console.error("Error deleting drone:", err);
//        throw new Error("Failed to delete drone");
//      }
//    },
//  },
//};
import { Drone } from "../models/Drone.js";
import { Seller } from "../models/seller.model.js";

export const droneResolvers = {
  Query: {
    // Get all drones with seller info
    drones: async () => {
      try {
        const drones = await Drone.aggregate([
          {
            $lookup: {
              from: "sellers",
              localField: "sellerId",
              foreignField: "customId",
              as: "sellerInfo",
            },
          },
          { $unwind: "$sellerInfo" },
          {
            $project: {
              droneId: 1,
              name: 1,
              brand: 1,
              uin: 1,
              price: 1,
              description: 1,
              image: 1,
              status: 1,
              wishlist: 1,
              sellerId: 1,
              "sellerInfo.email": 1,
              "sellerInfo.phoneNumber": 1,
            },
          },
        ]);
        return drones;
      } catch (err) {
        console.error("Error fetching drones:", err);
        throw new Error("Failed to fetch drones");
      }
    },

    // Approved drones for a seller
    approvedDrones: async (_, { sellerId }) => {
      return Drone.find({ sellerId, status: "approved" });
    },

    // Pending drones for a seller
    pendingDrones: async (_, { sellerId }) => {
      return Drone.find({ sellerId, status: "pending" });
    },

    // Rejected drones for a seller
    rejectedDrones: async (_, { sellerId }) => {
      return Drone.find({ sellerId, status: "rejected" });
    },
  },

  Mutation: {
    // Create a new drone
    createDrone: async (_, { input }) => {
      try {
        const seller = await Seller.findOne({ customId: input.sellerId });
        if (!seller) throw new Error("Seller not found");

        const newDrone = new Drone({
          droneId: input.droneId,
          name: input.name,
          brand: input.brand,
          uin: input.uin,
          price: input.price,
          description: input.description,
          image: input.image,
          status: "pending", // default status
          sellerId: input.sellerId,
        });

        const savedDrone = await newDrone.save();

        return {
          ...savedDrone.toObject(),
          sellerInfo: {
            email: seller.email,
            phoneNumber: seller.phoneNumber,
          },
        };
      } catch (err) {
        console.error("Error creating drone:", err);
        throw new Error("Failed to create drone: " + err.message);
      }
    },

    // Update drone status by UIN
    updateDroneStatus: async (_, { uin, status }) => {
      try {
        const updated = await Drone.findOneAndUpdate(
          { uin },
          { status },
          { new: true }
        );
        if (!updated) throw new Error("Drone not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        return {
          ...updated.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error updating drone status:", err);
        throw new Error("Failed to update drone status");
      }
    },

    // Delete drone by UIN
    deleteDrone: async (_, { uin }) => {
      try {
        const deleted = await Drone.findOneAndDelete({ uin });
        if (!deleted) throw new Error("Drone not found");

        const seller = await Seller.findOne({ customId: deleted.sellerId });
        return {
          ...deleted.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error deleting drone:", err);
        throw new Error("Failed to delete drone");
      }
    },
  },
};
