import { gql } from "apollo-server-express";

export const droneTypeDefs = gql`
  type Drone {
    id: ID!               # GraphQL ID
    name: String!
    brand: String!
    uin: String         # Optional
    price: Float!
    description: String!
    image: String         # Optional
    status: String!       # pending/approved/rejected
  }

  input DroneInput {
    name: String!
    brand: String!
    uin: String
    price: Float!
    description: String!
    image: String
  }

  type Query {
    drones: [Drone!]!          # Get all drones
    drone(id: ID!): Drone      # Get drone by ID
    rejectedDrones: [Drone!]!  # ✅ Get all rejected drones
  }

  type Mutation {
    createDrone(input: DroneInput!): Drone           # Create drone
    updateDrone(id: ID!, input: DroneInput!): Drone  # Update drone info
    updateDroneStatus(id: ID!, status: String!): Drone # Approve/Reject
    deleteDrone(id: ID!): Drone                      # ✅ Return deleted drone instead of just String
  }
`;
