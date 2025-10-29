import { Order } from "../models/order.model.js";
import { Drone } from "../models/Drone.js";
import { Part } from "../models/Parts.js";
import { Accessory } from "../models/Accessories.js";

// Fetch product details dynamically
async function getProductDetails(productId, type) {
  switch(type) {
    case "drone": return await Drone.findOne({ droneId: productId }).select("name price -_id");
    case "part": return await Part.findOne({ partId: productId }).select("name price -_id");
    case "accessory": return await Accessory.findOne({ accessoryId: productId }).select("name price -_id");
    default: return null;
  }
}

export const orderResolvers = {
  Query: {
    orders: async () => await Order.find()
  },

  Mutation: {
    // Create a new order (buyerId provided by user)
    createOrder: async (_, { buyerData, items, paymentData }) => {
      if (!buyerData.buyerId) throw new Error("buyerId is required");

      const detailedItems = await Promise.all(
        items.map(async (item) => {
          const product = await getProductDetails(item.productId, item.type);
          return {
            productId: item.productId,
            type: item.type,
            name: product?.name || "Unknown",
            price: product?.price || 0,
            quantity: item.quantity
          };
        })
      );

      const totalAmount = detailedItems.reduce((sum, i) => sum + i.price * i.quantity, 0);

      const order = new Order({
        orderId: `FHO${Date.now()}`, // or you can use counter if needed
        buyer: buyerData,
        items: detailedItems,
        totalAmount,
        payment: paymentData
      });

      await order.save();
      return order;
    },

    // Update buyer's address and phone using orderId
    updateOrder: async (_, { orderId, address, phone }) => {
      const updatedOrder = await Order.findOneAndUpdate(
        { orderId },
        { "buyer.address": address, "buyer.phone": phone },
        { new: true }
      );
      if (!updatedOrder) throw new Error("Order not found");
      return updatedOrder;
    },

    // Delete an order by orderId
    deleteOrder: async (_, { orderId }) => {
      const deletedOrder = await Order.findOneAndDelete({ orderId });
      if (!deletedOrder) throw new Error("Order not found");
      return deletedOrder;
    }
  }
};
