import { gql } from "apollo-server-express";

const jobTypeDefs = gql`
  type Job {
    id: ID!
    jobId: String!
    jobName: String!
    companyName: String!
    jobType: String
    experience: String
    location: String
    salary: String
    description: String
    requirement: String
    email: String
    phoneNumber: String
    status: String!
    sellerId: ID
    sellerCustomId: String
  }

  input JobInput {
    jobName: String!
    companyName: String!
    jobType: String
    experience: String
    location: String
    salary: String
    description: String
    requirement: String
    email: String
    phoneNumber: String
    sellerId: ID!  # ✅ Added to link job with seller
  }

  type Query {
    jobs: [Job!]!
    job(id: ID!): Job
  }

  type Mutation {
    addJob(input: JobInput!): Job!
    updateJob(id: ID!, input: JobInput!): Job
    updateStatus(id: ID!, status: String!): Job
    deleteJob(id: ID!): Job
  }
`;

export default jobTypeDefs;
