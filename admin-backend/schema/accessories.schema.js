import { gql } from "apollo-server-express";

export const accessoryTypeDefs = gql`
  type Accessory {
    id: ID!                        # MongoDB _id
    accessoryId: String         # Auto-generated: SELLER0001A0001
    name: String!
    brand: String!
    category: String              # Optional (e.g., charger, case, propeller)
    price: Float!
    description: String!
    image: String
    quantity: Int!                # ✅ Quantity of the accessory
    status: String!               # pending / approved / rejected
    sellerId: String              # Seller reference ID (optional for frontend)
  }

  input AccessoryInput {
    name: String!
    brand: String!
    category: String
    price: Float!
    description: String!
    image: String
    quantity: Int
    sellerId: ID!                 # Seller required to generate accessoryId
  }

  type Query {
    accessories: [Accessory!]!              # Get all accessories
    accessory(id: ID!): Accessory           # Get single accessory
    rejectedAccessories: [Accessory!]!     # Get all rejected accessories
  }

  type Mutation {
    createAccessory(input: AccessoryInput!): Accessory
    updateAccessory(id: ID!, input: AccessoryInput!): Accessory
    updateAccessoryStatus(id: ID!, status: String!): Accessory
    deleteAccessory(id: ID!): Accessory
  }
`;
