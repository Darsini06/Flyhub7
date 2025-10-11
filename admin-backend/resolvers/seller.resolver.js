import { Seller, generateSellerCustomId } from '../models/seller.model.js';
import { finished } from 'stream/promises';
import fs from 'fs';
import path from 'path';

export const sellerResolvers = {
  Query: {
    getSellers: async () => await Seller.find(),
    getSeller: async (_, { customId }) => {
      let seller = await Seller.findOne({ customId });
      if (!seller) seller = await Seller.findById(customId);
      return seller;
    },
  },

  Mutation: {
    createSeller: async (_, { input }) => {
      try {
        const seller = new Seller({
          companyName: input.companyName,
          PANnumber: input.PANnumber,
          gstNumber: input.gstNumber,
          address: input.address,
          bankIFCnumber: input.bankIFCnumber,
          bankAccountNumber: input.bankAccountNumber,
          authorized: input.authorized,
          email: input.email,
          phoneNumber: input.phoneNumber,
          shippingAddresses: input.shippingAddresses || [],
          pickupAddresses: input.pickupAddresses || [],
          companyPan: input.companyPan,
          bankName: input.bankName,
          name: input.name,
          status: 'pending',
        });

        const savedSeller = await seller.save();
        return savedSeller;
      } catch (err) {
        console.error(err);
        throw new Error('Failed to create seller: ' + err.message);
      }
    },

    updateSeller: async (_, { customId, input }) => {
      const updateFields = {
        companyName: input.companyName,
        PANnumber: input.PANnumber,
        gstNumber: input.gstNumber,
        address: input.address,
        bankIFCnumber: input.bankIFCnumber,
        bankAccountNumber: input.bankAccountNumber,
        authorized: input.authorized,
        email: input.email,
        phoneNumber: input.phoneNumber,
        shippingAddresses: input.shippingAddresses || [],
        pickupAddresses: input.pickupAddresses || [],
        companyPan: input.companyPan,
        bankName: input.bankName,
        name: input.name,
      };

      // Try to update by customId, then by Mongo _id
      let updated = await Seller.findOneAndUpdate({ customId }, updateFields, { new: true });
      if (!updated) updated = await Seller.findByIdAndUpdate(customId, updateFields, { new: true });
      return updated;
    },

    // ✅ FIXED MUTATION
    changeSellerStatus: async (_, { customId, status }) => {
      // Find by either customId or Mongo _id
      let seller = await Seller.findOne({
        $or: [{ customId }, { _id: customId }],
      });

      if (!seller) throw new Error('Seller not found');

      seller.status = status;

      // If approving and no customId yet, generate one
      if (status === 'approved' && !seller.customId) {
        seller.customId = await generateSellerCustomId();
      }

      await seller.save();
      return seller;
    },

    // ✅ FIXED DELETE MUTATION
    deleteSeller: async (_, { customId }) => {
      const deleted = await Seller.findOneAndDelete({
        $or: [{ customId }, { _id: customId }],
      });

      if (!deleted) throw new Error('Seller not found for deletion');
      return deleted;
    },
  },
};
