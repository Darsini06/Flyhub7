import { ReturnRequest } from "../models/returnRequest.model.js";
import { Seller } from "../models/seller.model.js";
import { Order } from "../models/order.model.js";

// Helper: generate unique returnId
async function generateReturnId() {
  const count = await ReturnRequest.countDocuments();
  return `FHR${count + 1}`;
}

export const returnResolvers = {
  Query: {
    returnRequests: async () => {
      const returns = await ReturnRequest.find().sort({ createdAt: -1 });

      const populatedReturns = await Promise.all(
        returns.map(async (ret) => {
          const order = await Order.findOne({ orderId: ret.orderId });
          if (!order) return ret;

          const item = order.items.find(i => i.productId === ret.productId);
          const sellerId = item?.sellerId;

          const seller = sellerId
            ? await Seller.findOne({ customId: sellerId }).select(
                "customId name phoneNumber email address"
              )
            : null;

          return {
            ...ret._doc,
            seller: seller
              ? {
                  sellerId: seller.customId,
                  name: seller.name,
                  phone: seller.phoneNumber,
                  email: seller.email,
                  address: seller.address,
                }
              : null,
            buyer: order.buyer || null,
          };
        })
      );

      return populatedReturns;
    },
  },

  Mutation: {
    requestReturn: async (_, { data }) => {
      const order = await Order.findOne({ orderId: data.orderId });
      if (!order) throw new Error("Order not found");

      const item = order.items.find(i => i.productId === data.productId);
      if (!item) throw new Error("Product not found in order");

      const sellerId = item.sellerId;
      const buyerId = order.buyer.buyerId;

      const returnId = await generateReturnId();

      const newReturn = await ReturnRequest.create({
        returnId,
        ...data,
        sellerId,
        buyerId,
      });

      const seller = await Seller.findOne({ customId: sellerId }).select(
        "customId name phoneNumber email address"
      );

      return {
        ...newReturn._doc,
        seller: seller
          ? {
              sellerId: seller.customId,
              name: seller.name,
              phone: seller.phoneNumber,
              email: seller.email,
              address: seller.address,
            }
          : null,
        buyer: order.buyer || null,
      };
    },

    deleteReturn: async (_, { returnId }) => {
      const deletedReturn = await ReturnRequest.findOneAndDelete({ returnId });
      if (!deletedReturn) throw new Error("Return request not found");
      return deletedReturn;
    },
  },
};
