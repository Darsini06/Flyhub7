import { gql } from "apollo-server-express";

export const serviceTypeDefs = gql`
  type WishlistUser {
    userId: ID!
    addedAt: String
  }

  type Service {
    id: ID!
    name: String!
    specificDrone: String!
    experience: Float!
    location: String!
    description: String
    price: Float!
    image: String
    status: String
    wishlist: [WishlistUser]
  }

  input ServiceInput {
    name: String!
    specificDrone: String!
    experience: Float!
    location: String!
    description: String
    price: Float!
    image: String
    status: String
  }

  type Query {
    services: [Service!]!
    service(id: ID!): Service
  }

  type Mutation {
    createService(input: ServiceInput!): Service
    updateServiceStatus(id: ID!, status: String!): Service
    deleteService(id: ID!): Service
    addToWishlistService(serviceId: ID!, userId: ID!): Service
    removeFromWishlistService(serviceId: ID!, userId: ID!): Service
  }
`;
