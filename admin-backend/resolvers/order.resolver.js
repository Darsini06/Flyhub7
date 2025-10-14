import { Order } from '../models/order.model.js';

export const orderResolvers = {
  Query: {
    getOrders: async () => await Order.find(),
    getOrder: async (_, { orderId }) => await Order.findOne({ orderId }),
  },

  Mutation: {
    createOrder: async (_, { input }) => {
      // ensure unique orderId
      const existing = await Order.findOne({ orderId: input.orderId });
      if (existing) throw new Error('Order with this orderId already exists');

      const orderData = {
        orderId: input.orderId,
        buyer: input.buyer,
        products: input.products,
        totalAmount: input.totalAmount,
        status: 'PENDING',
        shippingAddress: input.shippingAddress,
        payment: input.payment,
        orderDate: new Date(),
        updatedAt: new Date()
      };

      const order = new Order(orderData);
      return await order.save();
    },

    updateOrderStatus: async (_, { orderId, status }) => {
      const order = await Order.findOneAndUpdate(
        { orderId },
        { status, updatedAt: new Date() },
        { new: true }
      );
      if (!order) throw new Error('Order not found');
      return order;
    },

    deleteOrder: async (_, { orderId }) => {
      const deleted = await Order.findOneAndDelete({ orderId });
      return deleted;
    }
  }
};