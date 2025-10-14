import { Service } from "../models/service.js";

export const serviceResolvers = {
  Query: {
    services: async () => {
      const services = await Service.find();
      return services.map((s) => ({ id: s._id.toString(), ...s._doc }));
    },
    service: async (_, { id }) => {
      const s = await Service.findById(id);
      return s ? { id: s._id.toString(), ...s._doc } : null;
    },
    rejectedServices: async () => {
      const services = await Service.find({ status: "rejected" });
      return services.map((s) => ({ id: s._id.toString(), ...s._doc }));
    },
  },

  Mutation: {
    createService: async (_, { input }) => {
      const service = new Service(input);
      const saved = await service.save();
      return { id: saved._id.toString(), ...saved._doc };
    },
    updateService: async (_, { id, input }) => {
      const updated = await Service.findByIdAndUpdate(id, input, { new: true });
      return updated ? { id: updated._id.toString(), ...updated._doc } : null;
    },
    updateServiceStatus: async (_, { id, status }) => {
      const updated = await Service.findByIdAndUpdate(id, { status }, { new: true });
      return updated ? { id: updated._id.toString(), ...updated._doc } : null;
    },
    deleteService: async (_, { id }) => {
      const deleted = await Service.findByIdAndDelete(id);
      if (!deleted) throw new Error("Service not found");
      return { id: deleted._id.toString(), ...deleted._doc };
    },
  },
};
