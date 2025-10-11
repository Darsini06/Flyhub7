import Drone from "../models/Drone.js";

export const droneResolvers = {
  Query: {
    drones: async () => {
      const drones = await Drone.find();
      return drones.map((d) => ({ id: d._id.toString(), ...d._doc }));
    },

    drone: async (_, { id }) => {
      const d = await Drone.findById(id);
      return d ? { id: d._id.toString(), ...d._doc } : null;
    },

    rejectedDrones: async () => {
      const drones = await Drone.find({ status: "rejected" });
      return drones.map((d) => ({ id: d._id.toString(), ...d._doc }));
    },
  },

  Mutation: {
    createDrone: async (_, { input }) => {
      try {
        // 🔹 Generate custom Drone ID here
        const generateDroneId = async () => {
          const lastDrone = await Drone.findOne().sort({ createdAt: -1 });
          if (!lastDrone || !lastDrone.droneId) return "FLYHUBD01";

          const lastIdNumber = parseInt(lastDrone.droneId.replace("FLYHUBD", ""), 10);
          const newIdNumber = lastIdNumber + 1;
          return "FLYHUBD" + newIdNumber.toString().padStart(2, "0");
        };

        const newDroneId = await generateDroneId();

        const drone = new Drone({
          ...input,
          droneId: newDroneId,
          status: "pending",
        });

        const saved = await drone.save();
        return { id: saved._id.toString(), ...saved._doc };
      } catch (err) {
        console.error("❌ Error creating drone:", err);
        throw new Error("Failed to create drone");
      }
    },

    updateDrone: async (_, { id, input }) => {
      const updated = await Drone.findByIdAndUpdate(id, input, { new: true });
      return updated ? { id: updated._id.toString(), ...updated._doc } : null;
    },

    updateDroneStatus: async (_, { id, status }) => {
      const updated = await Drone.findByIdAndUpdate(id, { status }, { new: true });
      return updated ? { id: updated._id.toString(), ...updated._doc } : null;
    },

    deleteDrone: async (_, { id }) => {
      const deleted = await Drone.findByIdAndDelete(id);
      if (!deleted) throw new Error("Drone not found");
      return { id: deleted._id.toString(), ...deleted._doc };
    },

    addToWishlistDrone: async (_, { droneId, userId }) => {
      const drone = await Drone.findById(droneId);
      if (!drone) throw new Error("Drone not found");

      const exists = drone.wishlist.some((item) => item.userId.toString() === userId);
      if (!exists) {
        drone.wishlist.push({ userId, addedAt: new Date() });
        await drone.save();
      }

      return { id: drone._id.toString(), ...drone._doc };
    },

    removeFromWishlistDrone: async (_, { droneId, userId }) => {
      const drone = await Drone.findById(droneId);
      if (!drone) throw new Error("Drone not found");

      drone.wishlist = drone.wishlist.filter((item) => item.userId.toString() !== userId);
      await drone.save();

      return { id: drone._id.toString(), ...drone._doc };
    },

    assignSellerToDrone: async (_, { droneId, sellerId }) => {
      const updated = await Drone.findByIdAndUpdate(
        droneId,
        { sellerId: sellerId },
        { new: true }
      );
      if (!updated) throw new Error("Drone not found or failed to assign seller");
      return { id: updated._id.toString(), ...updated._doc };
    },
  },
};
