import Drone from "../models/Drone.js";

export const droneResolvers = {
  Query: {
    drones: async () => {
      const drones = await Drone.find();
      return drones.map((d) => ({
        id: d._id.toString(),   // ✅ convert _id → id
        ...d._doc,
      }));
    },
    drone: async (_, { id }) => {
      const d = await Drone.findById(id);
      return d ? { id: d._id.toString(), ...d._doc } : null;
    },
  },

  Mutation: {
    createDrone: async (_, { input }) => {
      try {
        const drone = new Drone({
          ...input,
          status: "pending", // Default status
        });

        const saved = await drone.save();

        return {
          id: saved._id.toString(),   // ✅ GraphQL wants id, not _id
          ...saved._doc,
        };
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
  return {
    id: deleted._id.toString(),
    ...deleted._doc,
  };
},


  },
};