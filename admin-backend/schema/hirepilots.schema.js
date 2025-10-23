import { gql } from "apollo-server-express";

const hirePilotTypeDefs = gql`
  type Price {
    perHour: Float!
    perDay: Float!
  }

  type File {
    filename: String
    mimetype: String
    encoding: String
    url: String
  }

  type Certification {
    filename: String!
    contentType: String!
  }

  type HirePilot {
    id: ID!
    pilotId: String!
    sellerId: ID!
    pilotName: String!
    availability: Boolean!
    specification: String
    price: Price!
    certifications: [Certification]
    resume: File
    description: String
    email: String!
    phoneNumber: String!
  }

  input PriceInput {
    perHour: Float!
    perDay: Float!
  }

  input CertificationInput {
    filename: String!
    contentType: String!
    data: String!
  }

  input FileInput {
    filename: String!
    contentType: String!
    data: String!
  }

  input HirePilotInput {
    sellerId: ID!
    pilotName: String!
    availability: Boolean
    specification: String
    price: PriceInput!
    certifications: [CertificationInput]
    resume: FileInput
    description: String
    email: String!
    phoneNumber: String!
  }

  type Query {
    hirePilots: [HirePilot]
    hirePilot(id: ID!): HirePilot
  }

  type Mutation {
    addHirePilot(input: HirePilotInput!): HirePilot
    updateHirePilot(id: ID!, input: HirePilotInput!): HirePilot
    deleteHirePilot(id: ID!): HirePilot
  }
`;

export default hirePilotTypeDefs;
