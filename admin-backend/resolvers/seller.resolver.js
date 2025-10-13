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
    // Fetch sellers by status. Only 'pending' sellers are returned to match backend requirement.
    getSellersByStatus: async (_,{ status }) => {
      // If a status is provided but it's not 'pending', ignore it and still return only pending sellers.
      // This ensures the query only returns pending sellers in the database.
      return await Seller.find({ status: 'pending' });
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

      // customId will be generated in the Seller model pre-save hook
      const savedSeller = await seller.save();
      return savedSeller; // must return the saved document
    } catch (err) {
      console.error(err);
      throw new Error("Failed to create seller: " + err.message); // return a proper error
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



      // Try to update by customId first, then by mongo _id
      let updated = await Seller.findOneAndUpdate({ customId }, updateFields, { new: true });
      if (!updated) updated = await Seller.findByIdAndUpdate(customId, updateFields, { new: true });
      return updated;
    },

    changeSellerStatus: async (_, { customId, status }) => {
      // Find seller by customId
      let seller = await Seller.findOne({ customId });

      if (!seller) throw new Error('Seller not found');

      // Update status
      seller.status = status;

      // No customId generation on approval anymore. customId is created at document creation time.
      // If desired, additional business rules for handling customId on status changes can be added here.

      await seller.save();
      return seller;
    },

    // Note: getSellersByStatus is implemented as a Query above and intentionally not exposed as a Mutation.

    deleteSeller: async (_, { customId }) => {
      let deleted = await Seller.findOneAndDelete({ customId });
      if (!deleted) deleted = await Seller.findByIdAndDelete(customId);
      return deleted;
    },
  },
};