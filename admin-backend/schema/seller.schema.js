import { gql } from 'apollo-server-express';

export const sellerTypeDefs = gql`
  scalar Upload

  type Seller {
    id: ID!
    companyName: String!
    PANnumber: String!
    gstNumber: String!
    address: String!
    bankIFCnumber: String!
    bankAccountNumber: String!
    authorized: String!
    email: String!
    phoneNumber: String!
    status: String!
    shippingAddresses: [String!]
    pickupAddresses: [String!]
    companyPan: String!
    bankName: String!
    name: String!
    Drones: [Drone!]!
  }

  input SellerInput {
    companyName: String!
    PANnumber: String!
    gstNumber: String
    address: String!
    bankIFCnumber: String!
    bankAccountNumber: String!
    authorized: String!
    email: String!
    phoneNumber: String!
    shippingAddresses: [String!]
    pickupAddresses: [String!]
    companyPan: String!
        bankName: String!
        name: String!

  }

  type Query {
    getSellers: [Seller!]!
    getSeller(id: ID!): Seller
  }

  type Mutation {
    createSeller(input: SellerInput!): Seller!
    updateSeller(id: ID!, input: SellerInput!): Seller!
    changeSellerStatus(id: ID!, status: String!): Seller!
    deleteSeller(id: ID!): Seller
  }
`;