import { Seller } from '../models/seller.model.js';
import { finished } from 'stream/promises';
import fs from 'fs';
import path from 'path';

const generateSellerId = async () => {
  const lastSeller = await Seller.findOne().sort({ createdAt: -1 });
  if (!lastSeller || !lastSeller.id) {
    return 'FLYHUBS01';
  }
  const lastIdNumber = parseInt(lastSeller.id.replace('FLYHUBS', ''), 10);
  const newIdNumber = lastIdNumber + 1;
  return 'FLYHUBS' + newIdNumber.toString().padStart(2, '0');
};

//const processUpload = async (upload, folder = 'uploads') => {
//  if (!upload) return null;
//  const { createReadStream, filename } = await upload;
//  const stream = createReadStream();
//  const uploadDir = path.join(process.cwd(), folder);
//  if (!fs.existsSync(uploadDir)) fs.mkdirSync(uploadDir, { recursive: true });
//  const ext = path.extname(filename);
////  const uniqueFilename = ${Date.now()}-${Math.round(Math.random() * 1E9)}${ext};
////  const filePath = path.join(uploadDir, uniqueFilename);
//  const out = fs.createWriteStream(filePath);
//  stream.pipe(out);
//  await finished(out);
//  return /uploads/${uniqueFilename};
//};

export const sellerResolvers = {
  Query: {
    getSellers: async () => await Seller.find(),
    getSeller: async (_, { id }) => await Seller.findOne({ id }),
  },
  Mutation: {
    createSeller: async (_, { input }) => {
      const id = await generateSellerId();


      const seller = new Seller({
        id,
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

      return await seller.save();
    },

    updateSeller: async (_, { id, input }) => {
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

      // if (input.PANpdf) updateFields.PANpdf = await processUpload(input.PANpdf);
      // if (input.gstpdf) updateFields.gstpdf = await processUpload(input.gstpdf);
      // if (input.bankdetailspdf) updateFields.bankdetailspdf = await processUpload(input.bankdetailspdf);
      // if (input.authorizedpdf) updateFields.authorizedpdf = await processUpload(input.authorizedpdf);

      return await Seller.findOneAndUpdate({ id }, updateFields, { new: true });
    },

    changeSellerStatus: async (_, { id, status }) => {
      return await Seller.findOneAndUpdate({ id }, { status }, { new: true });
    },

    deleteSeller: async (_, { id }) => {
      return await Seller.findOneAndDelete({ id });
    },
  },
};