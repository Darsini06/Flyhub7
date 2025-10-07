import { gql } from "apollo-server-express";

export const accessoryTypeDefs = gql`
  type Accessory {
    id: ID!               # GraphQL ID
    name: String!
    brand: String!
    category: String       # Optional, e.g., charger, case, propeller
    price: Float!
    description: String!
    image: String          # Optional
    status: String!        # pending/approved/rejected
  }

  input AccessoryInput {
    name: String!
    brand: String!
    category: String
    price: Float!
    description: String!
    image: String
  }

  type Query {
    accessories: [Accessory!]!          # Get all accessories
    accessory(id: ID!): Accessory       # Get accessory by ID
    rejectedAccessories: [Accessory!]!  # Get all rejected accessories
  }

  type Mutation {
    createAccessory(input: AccessoryInput!): Accessory             # Create accessory
    updateAccessory(id: ID!, input: AccessoryInput!): Accessory    # Update accessory info
    updateAccessoryStatus(id: ID!, status: String!): Accessory     # Approve/Reject
    deleteAccessory(id: ID!): Accessory                            # Return deleted accessory
  }
`;
