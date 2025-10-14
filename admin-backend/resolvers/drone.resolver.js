import { Drone } from "../models/Drone.js";
import { Seller } from "../models/seller.model.js";

export const droneResolvers = {
  Query: {
    drones: async () => {
      const drones = await Drone.find().populate("sellerId", "customId");
      return drones.map((d) => ({
        id: d._id.toString(),
        droneId: d.droneId,
        name: d.name,
        brand: d.brand,
        price: d.price,
        status: d.status,
        quantity: d.quantity,
        sellerCustomId: d.sellerId ? d.sellerId.customId : null
      }));
    },

    drone: async (_, { id }) => {
      const d = await Drone.findById(id).populate("sellerId", "customId");
      if (!d) return null;
      return {
        id: d._id.toString(),
        droneId: d.droneId,
        name: d.name,
        brand: d.brand,
        price: d.price,
        status: d.status,
        quantity: d.quantity,
        sellerCustomId: d.sellerId ? d.sellerId.customId : null
      };
    },

    rejectedDrones: async () => {
      const drones = await Drone.find({ status: "rejected" }).populate("sellerId", "customId");
      return drones.map((d) => ({
        id: d._id.toString(),
        droneId: d.droneId,
        name: d.name,
        brand: d.brand,
        price: d.price,
        status: d.status,
        quantity: d.quantity,
        sellerCustomId: d.sellerId ? d.sellerId.customId : null
      }));
    },
  },

  Mutation: {
    createDrone: async (_, { input }) => {
      const drone = new Drone(input);
      const saved = await drone.save();
      return {
        id: saved._id.toString(),
        droneId: saved.droneId,
        name: saved.name,
        brand: saved.brand,
        price: saved.price,
        status: saved.status,
        quantity: saved.quantity,
        sellerCustomId: input.sellerId ? (await Seller.findById(input.sellerId)).customId : null
      };
    },

    updateDrone: async (_, { id, input }) => {
      const updated = await Drone.findByIdAndUpdate(id, input, { new: true }).populate("sellerId", "customId");
      if (!updated) return null;
      return {
        id: updated._id.toString(),
        droneId: updated.droneId,
        name: updated.name,
        brand: updated.brand,
        price: updated.price,
        status: updated.status,
        quantity: updated.quantity,
        sellerCustomId: updated.sellerId ? updated.sellerId.customId : null
      };
    },

    updateDroneStatus: async (_, { id, status }) => {
      const updated = await Drone.findByIdAndUpdate(id, { status }, { new: true }).populate("sellerId", "customId");
      if (!updated) return null;
      return {
        id: updated._id.toString(),
        droneId: updated.droneId,
        name: updated.name,
        brand: updated.brand,
        price: updated.price,
        status: updated.status,
        quantity: updated.quantity,
        sellerCustomId: updated.sellerId ? updated.sellerId.customId : null
      };
    },

    deleteDrone: async (_, { id }) => {
      const deleted = await Drone.findByIdAndDelete(id).populate("sellerId", "customId");
      if (!deleted) throw new Error("Drone not found");
      return {
        id: deleted._id.toString(),
        droneId: deleted.droneId,
        name: deleted.name,
        brand: deleted.brand,
        price: deleted.price,
        status: deleted.status,
        quantity: deleted.quantity,
        sellerCustomId: deleted.sellerId ? deleted.sellerId.customId : null
      };
    },

    addToWishlistDrone: async (_, { droneId, userId }) => {
      const drone = await Drone.findById(droneId).populate("sellerId", "customId");
      if (!drone) throw new Error("Drone not found");
      if (!drone.wishlist.some((item) => item.userId.toString() === userId)) {
        drone.wishlist.push({ userId, addedAt: new Date() });
        await drone.save();
      }
      return {
        id: drone._id.toString(),
        droneId: drone.droneId,
        name: drone.name,
        brand: drone.brand,
        price: drone.price,
        status: drone.status,
        quantity: drone.quantity,
        sellerCustomId: drone.sellerId ? drone.sellerId.customId : null
      };
    },

    removeFromWishlistDrone: async (_, { droneId, userId }) => {
      const drone = await Drone.findById(droneId).populate("sellerId", "customId");
      if (!drone) throw new Error("Drone not found");
      drone.wishlist = drone.wishlist.filter((item) => item.userId.toString() !== userId);
      await drone.save();
      return {
        id: drone._id.toString(),
        droneId: drone.droneId,
        name: drone.name,
        brand: drone.brand,
        price: drone.price,
        status: drone.status,
        quantity: drone.quantity,
        sellerCustomId: drone.sellerId ? drone.sellerId.customId : null
      };
    },

    assignSellerToDrone: async (_, { droneId, sellerId }) => {
      const updated = await Drone.findByIdAndUpdate(
        droneId,
        { sellerId },
        { new: true }
      ).populate("sellerId", "customId");
      if (!updated) throw new Error("Drone not found or failed to assign seller");
      return {
        id: updated._id.toString(),
        droneId: updated.droneId,
        name: updated.name,
        brand: updated.brand,
        price: updated.price,
        status: updated.status,
        quantity: updated.quantity,
        sellerCustomId: updated.sellerId ? updated.sellerId.customId : null
      };
    }
  }
};
