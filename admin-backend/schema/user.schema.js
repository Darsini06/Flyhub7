import { gql } from "apollo-server-express";

export const userTypeDefs = gql`
  type User {
    id: ID!
    name: String!
    email: String!
    phoneNo:String!
    address:[String!]
    token: String
  }

  type Query {
    users: [User]
    user(id: ID!): User
  }

  type Mutation {
    signup(name: String!, email: String!, password: String!): User
    login(email: String!, password: String!): User
  }
`;
