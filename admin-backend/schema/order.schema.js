import { gql } from 'apollo-server-express';

export const orderTypeDefs = gql`
  type BuyerInfo {
    id: ID
    name: String
    email: String
    phoneNumber: String
  }

  type ProductInfo {
    productId: ID!
    name: String!
    quantity: Int!
    price: Float!
  }

  type PaymentInfo {
    mode: String!
    status: String!
    transactionId: String
  }

  type Order {
    id: ID!
    orderId: String!
    buyer: BuyerInfo!
    products: [ProductInfo!]!
    totalAmount: Float!
    status: String!
    shippingAddress: String!
    payment: PaymentInfo!
    orderDate: String!
    updatedAt: String!
  }

  input BuyerInput {
    id: ID
    name: String!
    email: String!
    phoneNumber: String!
  }

  input ProductInput {
    productId: ID!
    name: String!
    quantity: Int!
    price: Float!
  }

  input PaymentInput {
    mode: String!
    status: String!
    transactionId: String
  }

  input CreateOrderInput {
    orderId: String!
    buyer: BuyerInput!
    products: [ProductInput!]!
    totalAmount: Float!
    shippingAddress: String!
    payment: PaymentInput!
  }

  type Query {
    getOrders: [Order!]!
    getOrder(orderId: String!): Order
  }

  type Mutation {
    createOrder(input: CreateOrderInput!): Order!
    updateOrderStatus(orderId: String!, status: String!): Order!
    deleteOrder(orderId: String!): Order
  }
`;