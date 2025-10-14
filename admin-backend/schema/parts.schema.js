import { gql } from "apollo-server-express";

export const partTypeDefs = gql`
  type Part {
    id: ID!                   # MongoDB _id
    partId: String           # Custom Part ID: FLYHUB0001P0001
    name: String!
    brand: String!
    price: Float!
    description: String!
    image: String              # Optional
    status: String!            # pending/approved/rejected
    quantity: Int!             # Quantity of the part
    sellerId: String     # Seller's customId (FLYHUB0001)
  }

  input PartInput {
    name: String!
    brand: String!
    price: Float!
    description: String!
    image: String
    quantity: Int
    sellerId: ID!              # Assign seller when creating part
  }

  type Query {
    parts: [Part!]!             # Get all parts
    part(id: ID!): Part         # Get part by ID
    rejectedParts: [Part!]!     # Get all rejected parts
  }

  type Mutation {
    createPart(input: PartInput!): Part
    updatePart(id: ID!, input: PartInput!): Part
    updatePartStatus(id: ID!, status: String!): Part
    deletePart(id: ID!): Part
  }
`;
