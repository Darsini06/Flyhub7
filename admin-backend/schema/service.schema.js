import { gql } from "apollo-server-express";

export const serviceTypeDefs = gql`
  type Service {
    id: ID!
    serviceId: String       # Custom ID like sellerID + SS + 0001
    name: String!
    brand: String
    specificDrone: String!    # Added field for drone type
    experience: Int!          # Years of experience
    description: String
    price: Float!
    location: String!
    image: String
    quantity: Int!
    status: String!           # pending/approved/rejected
    sellerId: String!
    sellerCustomId: String!   # Seller's customId
    createdAt: String
    updatedAt: String
  }

  input ServiceInput {
    name: String!
    brand: String
    specificDrone: String!
    experience: Int!
    description: String
    price: Float!
    location: String!
    image: String
    quantity: Int
    sellerId: ID!
  }

  type Query {
    services: [Service!]!             # Get all services
    service(id: ID!): Service         # Get service by ID
    rejectedServices: [Service!]!     # Get all rejected services
  }

  type Mutation {
    createService(input: ServiceInput!): Service
    updateService(id: ID!, input: ServiceInput!): Service
    updateServiceStatus(id: ID!, status: String!): Service
    deleteService(id: ID!): Service
  }
`;
