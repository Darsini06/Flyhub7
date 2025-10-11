import { gql } from 'apollo-server-express';

export const rentalTypeDefs = gql`
  type Rental {
    id: ID!
    name: String!
    brand: String
    location: String
    pricePerHour: Float!
    pricePerDay: Float!
    description: String
    status: String
    image: String
    createdAt: String
    updatedAt: String
  }

  input RentalInput {
    name: String!
    brand: String
    location: String
    pricePerHour: Float!
    pricePerDay: Float!
    description: String
    image: String
    status: String
  }

  type Query {
    rentals: [Rental!]!
    rental(id: ID!): Rental
  }

  type Mutation {
    createRental(input: RentalInput!): Rental
    updateRentalStatus(id: ID!, status: String!): Rental
    updateRental(id: ID!, input: RentalInput!): Rental
    deleteRental(id: ID!): Rental
  }
`;
