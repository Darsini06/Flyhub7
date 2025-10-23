//import { gql } from 'apollo-server-express';
//
//export const rentalTypeDefs = gql`
//  type Rental {
//    id: ID!
//    rentalId: String     # Auto-generated
//    name: String!
//    brand: String
//    location: String
//    pricePerHour: Float!
//    pricePerDay: Float!
//    description: String
//    image: String
//    quantity: Int!
//    status: String
//    sellerId: ID!
//    sellerCustomId: String
//    createdAt: String
//    updatedAt: String
//  }
//
//  input RentalInput {
//    name: String!
//    brand: String
//    location: String
//    pricePerHour: Float!
//    pricePerDay: Float!
//    description: String
//    image: String
//    quantity: Int
//    sellerId: ID!
//  }
//
//  type Query {
//    rentals: [Rental!]!
//    rental(id: ID!): Rental
//  }
//
//  type Mutation {
//    createRental(input: RentalInput!): Rental
//    updateRentalStatus(id: ID!, status: String!): Rental
//    updateRental(id: ID!, input: RentalInput!): Rental
//    deleteRental(id: ID!): Rental
//  }
//`;
//import { gql } from "apollo-server-express";
//
//export const rentalTypeDefs = gql`
//  type SellerInfo {
//    email: String
//    phoneNumber: String
//  }
//
//  type Rental {
//    rentalId: String
//    name: String!
//    brand: String
//    location: String
//    pricePerHour: Float!
//    pricePerDay: Float!
//    description: String
//    image: String
//    quantity: Int
//    status: String!
//    sellerId: String
//    sellerInfo: SellerInfo
//  }
//
//  input RentalInput {
//    name: String!
//    brand: String
//    location: String
//    pricePerHour: Float!
//    pricePerDay: Float!
//    description: String
//    image: String
//    quantity: Int
//    sellerId: String!
//  }
//
//  type Query {
//    rentals: [Rental!]
//    rental(rentalId: String!): Rental
//  }
//
//  type Mutation {
//    createRental(input: RentalInput!): Rental
//    updateRentalStatus(rentalId: String!, status: String!): Rental
//    updateRental(rentalId: String!, input: RentalInput!): Rental
//    deleteRental(rentalId: String!): Rental
//  }
//`;
//

import { gql } from "apollo-server-express";

export const rentalTypeDefs = gql`
  type SellerInfo {
    email: String
    phoneNumber: String
  }

  type Rental {
    rentalId: String          # Auto-generated unique ID (like seller-based sequence)
    uin: String            # ✅ Unique Identification Number (main identifier for mutations)
    name: String!
    brand: String
    location: String
    pricePerHour: Float!
    pricePerDay: Float!
    description: String
    image: String
    quantity: Int
    status: String!
    sellerId: String
    sellerInfo: SellerInfo
  }

  input RentalInput {
    uin: String              # ✅ You provide this (like drone’s UIN)
    name: String!
    brand: String
    location: String
    pricePerHour: Float!
    pricePerDay: Float!
    description: String
    image: String
    quantity: Int
    sellerId: String!
  }

  type Query {
    rentals: [Rental!]            # Get all rentals
    rental(uin: String!): Rental  # Get rental by UIN
    rejectedRentals: [Rental!]    # Get rejected rentals
  }

  type Mutation {
    createRental(input: RentalInput!): Rental
    updateRentalStatus(uin: String!, status: String!): Rental
    updateRental(uin: String!, input: RentalInput!): Rental
    deleteRental(uin: String!): Rental
  }
`;

