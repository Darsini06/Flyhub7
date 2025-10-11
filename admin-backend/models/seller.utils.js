//import { Seller } from './seller.model.js';
//
//export const generateSellerCustomId = async () => {
//  const prefix = 'FLYHUBS';
//  const last = await Seller.findOne().sort({ createdAt: -1 }).lean();
//  if (!last || !last.id) return `${prefix}0001`;
//
//  const lastNum = parseInt(last.id.replace(prefix, ''), 10);
//  const nextNum = lastNum + 1;
//  return `${prefix}${String(nextNum).padStart(4, '0')}`;
//};
