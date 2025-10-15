import { gql } from "apollo-server-express";

const jobTypeDefs = gql`
  type Job {
    id: ID!
    customId: String!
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
    createdAt: String
    updatedAt: String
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
  }

  type Query {
    jobs: [Job!]!
    job(id: ID!): Job
  }

  type Mutation {
    addJob(job: JobInput!): Job!
    updateJob(id: ID!, job: JobInput!): Job
    updateStatus(id: ID!, status: String!): Job
    deleteJob(id: ID!): Job
  }
`;

export default jobTypeDefs;
