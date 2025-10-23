import { gql } from 'apollo-server-express';



export const sellerTypeDefs = gql`

  type Seller {

    customId: ID

    name: String!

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

    Drones: [Drone!]!


  }



  input SellerInput {



    name: String!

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



  }



  type Query {

    getSellersByStatus(status: String!): [Seller!]!

    getSellers: [Seller!]!

    getSeller(customId: ID!): Seller

  }



  type Mutation {

    createSeller(input: SellerInput!): Seller!

    updateSeller(customId: ID!, input: SellerInput!): Seller!

    changeSellerStatus(customId: ID!, status: String!): Seller!

    deleteSeller(customId: ID!): Seller

  }

`;