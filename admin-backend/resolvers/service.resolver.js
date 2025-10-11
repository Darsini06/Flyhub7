import Service from "../models/service.js";

export const serviceResolvers = {
  Query: {
    services: async () => {
      const services = await Service.find();
      return services.map((s) => ({ id: s._id.toString(), ...s._doc }));
    },
    service: async (_, { id }) => {
      const service = await Service.findById(id);
      return service ? { id: service._id.toString(), ...service._doc } : null;
    },
  },

  Mutation: {
    createService: async (_, { input }) => {
      const service = new Service(input);
      const saved = await service.save();
      return { id: saved._id.toString(), ...saved._doc };
    },

    updateServiceStatus: async (_, { id, status }) => {
      const updated = await Service.findByIdAndUpdate(
        id,
        { status },
        { new: true }
      );
      return updated ? { id: updated._id.toString(), ...updated._doc } : null;
    },

    deleteService: async (_, { id }) => {
      const deleted = await Service.findByIdAndDelete(id);
      if (!deleted) throw new Error("Service not found");
      return { id: deleted._id.toString(), ...deleted._doc };
    },

    addToWishlistService: async (_, { serviceId, userId }) => {
      const service = await Service.findById(serviceId);
      if (!service) throw new Error("Service not found");

      const exists = service.wishlist.some(
        (item) => item.userId.toString() === userId
      );
      if (!exists) {
        service.wishlist.push({ userId, addedAt: new Date() });
        await service.save();
      }

      return { id: service._id.toString(), ...service._doc };
    },

    removeFromWishlistService: async (_, { serviceId, userId }) => {
      const service = await Service.findById(serviceId);
      if (!service) throw new Error("Service not found");

      service.wishlist = service.wishlist.filter(
        (item) => item.userId.toString() !== userId
      );
      await service.save();
      return { id: service._id.toString(), ...service._doc };
    },
  },
};
