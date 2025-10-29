import { Service } from "../models/service.js";
import { Seller } from "../models/seller.model.js";
import { sendSellerStatusMail } from "../utils/emailService.js";
export const serviceResolvers = {
  Query: {
    services: async () => {
      const services = await Service.find();
      return Promise.all(
        services.map(async (s) => {
          const seller = await Seller.findOne({ customId: s.sellerId });
          return {
            ...s.toObject(),
            sellerInfo: seller
              ? { email: seller.email, phoneNumber: seller.phoneNumber }
              : null,
          };
        })
      );
    },

    service: async (_, { serviceId }) => {
      const s = await Service.findOne({ serviceId });
      if (!s) throw new Error("Service not found");

      const seller = await Seller.findOne({ customId: s.sellerId });
      return {
        ...s.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },

    approvedServices: async (_, { sellerId }) => {
      return Service.find({ sellerId, status: "approved" });
    },

    pendingServices: async (_, { sellerId }) => {
      return Service.find({ sellerId, status: "pending" });
    },

    rejectedServices: async (_, { sellerId }) => {
      return Service.find({ sellerId, status: "rejected" });
    },
  },

  Mutation: {
    createService: async (_, { input }) => {
      const seller = await Seller.findOne({ customId: input.sellerId });
      if (!seller) throw new Error("Seller not found");

      const service = new Service(input);
      const saved = await service.save();

      return {
        ...saved.toObject(),
        sellerInfo: { email: seller.email, phoneNumber: seller.phoneNumber },
      };
    },

    updateService: async (_, { serviceId, input }) => {
      const updated = await Service.findOneAndUpdate({ serviceId }, input, {
        new: true,
      });
      if (!updated) throw new Error("Service not found");

      const seller = await Seller.findOne({ customId: updated.sellerId });
      return {
        ...updated.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },

//    updateServiceStatus: async (_, { serviceId, status }) => {
//      const updated = await Service.findOneAndUpdate(
//        { serviceId },
//        { status },
//        { new: true }
//      );
//      if (!updated) throw new Error("Service not found");
//
//      const seller = await Seller.findOne({ customId: updated.sellerId });
//      return {
//        ...updated.toObject(),
//        sellerInfo: seller
//          ? { email: seller.email, phoneNumber: seller.phoneNumber }
//          : null,
//      };
//    },
updateServiceStatus: async (_, { serviceId, status }) => {
      try {
        const updated = await Service.findOneAndUpdate(
          { serviceId },
          { status },
          { new: true }
        );
        if (!updated) throw new Error("Services not found");

        const seller = await Seller.findOne({ customId: updated.sellerId });
        if (seller && seller.email) {
          await sendSellerStatusMail({
            to: seller.email,
            productType: "services",
            productName: updated.name,
            status,
          });
        }

        return {
          ...updated.toObject(),
          sellerInfo: seller
            ? { email: seller.email, phoneNumber: seller.phoneNumber }
            : null,
        };
      } catch (err) {
        console.error("Error updating service status:", err);
        throw new Error("Failed to update service status");
      }
    },

    deleteService: async (_, { serviceId }) => {
      const deleted = await Service.findOneAndDelete({ serviceId });
      if (!deleted) throw new Error("Service not found");

      const seller = await Seller.findOne({ customId: deleted.sellerId });
      return {
        ...deleted.toObject(),
        sellerInfo: seller
          ? { email: seller.email, phoneNumber: seller.phoneNumber }
          : null,
      };
    },
  },
};
