import { gql } from "apollo-server-express";

export const droneTypeDefs = gql`
  type WishlistUser {
    userId: ID!
    addedAt: String
  }

  type Drone {
    id: ID!
    droneId: String        # Custom Drone ID
    name: String!
    brand: String!
    uin: String
    price: Float!
    description: String!
    image: String
    status: String!
    quantity: Int
    wishlist: [WishlistUser]
    sellerId: ID
  }

  input DroneInput {
    name: String!
    brand: String!
    uin: String
    price: Float!
    description: String!
    image: String
    status: String
    quantity: Int
  }

  type Query {
    drones: [Drone!]!
    drone(id: ID!): Drone
    rejectedDrones: [Drone!]!
  }

  type Mutation {
    createDrone(input: DroneInput!): Drone
    updateDrone(id: ID!, input: DroneInput!): Drone
    deleteDrone(id: ID!): Drone
    updateDroneStatus(id: ID!, status: String!): Drone

    addToWishlistDrone(droneId: ID!, userId: ID!): Drone
    removeFromWishlistDrone(droneId: ID!, userId: ID!): Drone

    assignSellerToDrone(droneId: ID!, sellerId: ID!): Drone
  }
`;
