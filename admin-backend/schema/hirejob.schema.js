import { gql } from "apollo-server-express";

const jobTypeDefs = gql`
  type Job {
    id: ID!
    customId: String!
    Name: String!
    phoneNumber: String
    email: String
    companyName: String!
    description: String
    location: String
    experience: String
    keyResponsibility: String
    jobType: String
    requirement: String
   remoteLocation: String
   salary: String
    status: Boolean!
  }

  input JobInput {
    Name: String!
    phoneNumber: String
    email: String
    companyName: String!
    description: String
    location: String
    experience: String
    keyResponsibility: String
    jobType: String
    requirement: String
    remoteLocation: String
  }

  type Query {
    jobs: [Job!]!
    job(id: ID!): Job
  }

  type Mutation {
    addJob(job: JobInput!): Job!
    updateJob(id: ID!, job: JobInput!): Job
    updateStatus(id: ID!, status: Boolean!): Job
    deleteJob(id: ID!): Job
  }
`;

export default jobTypeDefs;