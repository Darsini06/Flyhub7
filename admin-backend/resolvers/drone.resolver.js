////import { Drone } from "../models/Drone.js";
////import { Seller } from "../models/seller.model.js";
////import mongoose from "mongoose";
////
////export const droneResolvers = {
////  Query: {
////    // Get all drones with seller info
////    drones: async () => {
////      try {
////        const drones = await Drone.aggregate([
////          {
////            $lookup: {
////              from: "sellers",
////              localField: "sellerId",
////              foreignField: "customId",
////              as: "sellerInfo",
////            },
////          },
////          { $unwind: "$sellerInfo" },
////          {
////            $project: {
////              droneId: 1,
////              name: 1,
////              brand: 1,
////              uin: 1,
////              price: 1,
////              description: 1,
////              image: 1,
////              status: 1,
////              wishlist: 1,
////              sellerId: 1,
////              "sellerInfo.email": 1,
////              "sellerInfo.phoneNumber": 1,
////            },
////          },
////        ]);
////        return drones;
////      } catch (err) {
////        console.error("Error fetching drones:", err);
////        throw new Error("Failed to fetch drones");
////      }
////    },
////
////    // Get single drone by ID with seller info
////    drone: async (_, { id }) => {
////      try {
////        const drone = await Drone.aggregate([
////          { $match: { _id: new mongoose.Types.ObjectId(id) } },
////          {
////            $lookup: {
////              from: "sellers",
////              localField: "sellerId",
////              foreignField: "customId",
////              as: "sellerInfo",
////            },
////          },
////          { $unwind: "$sellerInfo" },
////          {
////            $project: {
////              droneId: 1,
////              name: 1,
////              brand: 1,
////              uin: 1,
////              price: 1,
////              description: 1,
////              image: 1,
////              status: 1,
////              wishlist: 1,
////              sellerId: 1,
////              "sellerInfo.email": 1,
////              "sellerInfo.phoneNumber": 1,
////            },
////          },
////        ]);
////
////        if (!drone || drone.length === 0) throw new Error("Drone not found");
////        return drone[0];
////      } catch (err) {
////        console.error("Error fetching drone:", err);
////        throw new Error("Failed to fetch drone");
////      }
////    },
////
////    // Get rejected drones with seller info
////    rejectedDrones: async () => {
////      try {
////        const rejected = await Drone.aggregate([
////          { $match: { status: "rejected" } },
////          {
////            $lookup: {
////              from: "sellers",
////              localField: "sellerId",
////              foreignField: "customId",
////              as: "sellerInfo",
////            },
////          },
////          { $unwind: "$sellerInfo" },
////          {
////            $project: {
////              droneId: 1,
////              name: 1,
////              brand: 1,
////              uin: 1,
////              price: 1,
////              description: 1,
////              image: 1,
////              status: 1,
////              wishlist: 1,
////              sellerId: 1,
////              "sellerInfo.email": 1,
////              "sellerInfo.phoneNumber": 1,
////            },
////          },
////        ]);
////        return rejected;
////      } catch (err) {
////        console.error("Error fetching rejected drones:", err);
////        throw new Error("Failed to fetch rejected drones");
////      }
////    },
////  },
////
////  Mutation: {
////    // Create a new drone with seller info
////   createDrone: async (_, { input }) => {
////     try {
////       console.log("CreateDrone input:", input);
////
////       const seller = await Seller.findOne({ customId: input.sellerId });
////       if (!seller) {
////         console.error("Seller not found for customId:", input.sellerId);
////         throw new Error("Seller not found");
////       }
////
////       const newDrone = new Drone({
////         droneId: input.droneId,
////         name: input.name,
////         brand: input.brand,
////         uin: input.uin,
////         price: input.price,
////         description: input.description,
////         image: input.image,
////         status: "pending",
////         sellerId: input.sellerId,
////       });
////
////       console.log("Saving drone:", newDrone);
////
////       const savedDrone = await newDrone.save();
////       console.log("Saved drone:", savedDrone);
////
////       return {
////         ...savedDrone.toObject(),
////         sellerInfo: {
////           email: seller.email,
////           phoneNumber: seller.phoneNumber,
////         },
////       };
////     } catch (err) {
////       console.error("Error creating drone (detailed):", err);
////       throw new Error("Failed to create drone: " + err.message);
////     }
////   },
////
////    // Update drone
////    updateDrone: async (_, { id, input }) => {
////      try {
////        const updatedDrone = await Drone.findByIdAndUpdate(id, input, { new: true });
////        if (!updatedDrone) throw new Error("Drone not found");
////
////        const seller = await Seller.findOne({ customId: updatedDrone.sellerId });
////
////        return {
////          ...updatedDrone.toObject(),
////          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
////        };
////      } catch (err) {
////        console.error("Error updating drone:", err);
////        throw new Error("Failed to update drone");
////      }
////    },
////
////    // Update drone status
////    updateDroneStatus: async (_, { id, status }) => {
////      try {
////        const updated = await Drone.findByIdAndUpdate(id, { status }, { new: true });
////        if (!updated) throw new Error("Drone not found");
////
////        const seller = await Seller.findOne({ customId: updated.sellerId });
////        return {
////          ...updated.toObject(),
////          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
////        };
////      } catch (err) {
////        console.error("Error updating drone status:", err);
////        throw new Error("Failed to update drone status");
////      }
////    },
////
////    // Delete drone
////    deleteDrone: async (_, { id }) => {
////      try {
////        const deleted = await Drone.findByIdAndDelete(id);
////        if (!deleted) throw new Error("Drone not found");
////
////        const seller = await Seller.findOne({ customId: deleted.sellerId });
////        return {
////          ...deleted.toObject(),
////          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
////        };
////      } catch (err) {
////        console.error("Error deleting drone:", err);
////        throw new Error("Failed to delete drone");
////      }
////    },
////  },
////};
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
//    // Update drone
//   // Update drone status by UIN
//   updateDroneStatus: async (_, { uin, status }) => {
//     try {
//       const updated = await Drone.findOneAndUpdate({ uin }, { status }, { new: true });
//       if (!updated) throw new Error("Drone not found");
//       const seller = await Seller.findOne({ customId: updated.sellerId });
//       return {
//         ...updated.toObject(),
//         sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//       };
//     } catch (err) {
//       console.error("Error updating drone status:", err);
//       throw new Error("Failed to update drone status");
//     }
//   };
//
//   // Delete drone by UIN
//   deleteDrone: async (_, { uin }) => {
//     try {
//       const deleted = await Drone.findOneAndDelete({ uin });
//       if (!deleted) throw new Error("Drone not found");
//       const seller = await Seller.findOne({ customId: deleted.sellerId });
//       return {
//         ...deleted.toObject(),
//         sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
//       };
//     } catch (err) {
//       console.error("Error deleting drone:", err);
//       throw new Error("Failed to delete drone");
//     }
//   };
//   },
//};
//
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

    // Get rejected drones with seller info
    rejectedDrones: async () => {
      try {
        const rejected = await Drone.aggregate([
          { $match: { status: "rejected" } },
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
        return rejected;
      } catch (err) {
        console.error("Error fetching rejected drones:", err);
        throw new Error("Failed to fetch rejected drones");
      }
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
          status: "pending",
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
        const updated = await Drone.findOneAndUpdate({ uin }, { status }, { new: true });
        if (!updated) throw new Error("Drone not found");
        const seller = await Seller.findOne({ customId: updated.sellerId });
        return {
          ...updated.toObject(),
          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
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
          sellerInfo: seller ? { email: seller.email, phoneNumber: seller.phoneNumber } : null,
        };
      } catch (err) {
        console.error("Error deleting drone:", err);
        throw new Error("Failed to delete drone");
      }
    },
  },
};

