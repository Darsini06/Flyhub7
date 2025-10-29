import { gql } from "apollo-server-express";

export const userTypeDefs = gql`
  type User {

    buyerId: String
    name: String
    email: String
    token: String
  }

  extend type Query {
    users: [User]
    user(id: ID!): User
  }

  extend type Mutation {
    signup(name: String!, email: String!, password: String!): User
    login(email: String!, password: String!): User
   updateUser(buyerId: String!, name: String, email: String, password: String): User
    deleteUser(buyerId: String!): String
  }
`;
