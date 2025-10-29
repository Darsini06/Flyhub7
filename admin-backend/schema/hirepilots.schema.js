//// schema/HirePilots.schema.js
//import { gql } from "apollo-server-express";
//
//const hirePilotTypeDefs = gql`
//  type Price {
//    perHour: Float!
//    perDay: Float!
//  }
//
//  type Certification {
//    filename: String!
//    contentType: String!
//  }
//
//  type File {
//    filename: String!
//    contentType: String!
//  }
//
//  type HirePilot {
//    id: ID!
//    pilotId: String
//    pilotCompany: String
//    location: String
//    sellerId: ID
//    pilotName: String
//    availability: Boolean
//    specification: String
//    price: Price!
//    certifications: [Certification]
//    resume: File
//    description: String
//    email: String
//    phoneNumber: String
//    status: String
//    seller: Seller
//  }
//
//  input PriceInput {
//    perHour: Float
//    perDay: Float
//  }
//
//  input CertificationInput {
//    filename: String
//    contentType: String
//     data: String #
//  }
//
//  input FileInput {
//    filename: String
//    contentType: String
//    data: String
//  }
//
//  input HirePilotInput {
//    pilotCompany: String!
//    location: String
//    email: String!
//    phoneNumber: String!
//    sellerId: ID!
//    pilotName: String!
//    availability: Boolean
//    specification: String
//    price: PriceInput!
//    certifications: [CertificationInput]
//    resume: FileInput
//    description: String
//  }
//
//  extend type Query {
//    hirePilots: [HirePilot]
//    hirePilot(pilotId: String!): HirePilot
//    hirePilotsBySeller(sellerId: ID!): [HirePilot]
//
//        approvedHirePilots: [HirePilot]
//        pendingHirePilots: [HirePilot]
//        rejectedHirePilots: [HirePilot]
//        hirePilotsByStatus(status: String!): [HirePilot]
//  }
//
//  extend type Mutation {
//    addHirePilot(input: HirePilotInput!): HirePilot
//    updateHirePilot(pilotId: String!, input: HirePilotInput!): HirePilot
//    updateHirePilotStatus(pilotId: String!, status: String!): HirePilot
//    deleteHirePilot(pilotId: String!): HirePilot
//  }
//`;
//
//export default hirePilotTypeDefs;

// schema/HirePilots.schema.js

import { gql } from "apollo-server-express";

const hirePilotTypeDefs = gql`
  type Price {
    perHour: Float!
    perDay: Float!
  }

  type Certification {
    url: String!
  }

  type File {
    url: String!
  }

  type HirePilot {

    pilotId: String
    pilotCompany: String
    location: String
    sellerId: ID
    pilotName: String
    availability: Boolean
    specification: String
    price: Price!
    certifications: [Certification]
    resume: File
    description: String
    email: String
    phoneNumber: String
    status: String
    seller: Seller
  }

  input PriceInput {
    perHour: Float
    perDay: Float
  }

  input CertificationInput {
    url: String!
  }

  input FileInput {
    url: String!
  }

  input HirePilotInput {
    pilotCompany: String!
    location: String
    email: String!
    phoneNumber: String!
    sellerId: ID!
    pilotName: String!
    availability: Boolean
    specification: String
    price: PriceInput!
    certifications: [CertificationInput]
    resume: FileInput
    description: String
  }

  extend type Query {
    hirePilots: [HirePilot]
    hirePilot(pilotId: String!): HirePilot
    hirePilotsBySeller(sellerId: ID!): [HirePilot]
    hirePilotsByStatus(status: String!): [HirePilot]


    sellerrejectedHirePilots(sellerId: String!): [HirePilot!]
    sellerapprovedHirePilots(sellerId: String!): [HirePilot!]
    sellerpendingHirePilots(sellerId: String!): [HirePilot!]

    buyerrejectedHirePilots(pilotId: String!): [HirePilot!]
    buyerapprovedHirePilots(pilotId: String!): [HirePilot!]
    buyerpendingHirePilots(pilotId: String!): [HirePilot!]

  }

  extend type Mutation {
    addHirePilot(input: HirePilotInput!): HirePilot
    updateHirePilot(pilotId: String!, input: HirePilotInput!): HirePilot
    updateHirePilotStatus(pilotId: String!, status: String!): HirePilot
    deleteHirePilot(pilotId: String!): HirePilot
  }
`;

export default hirePilotTypeDefs;