import { gql } from "apollo-server-express";

export const partTypeDefs = gql`
  type Part {
    id: ID!               # GraphQL ID
    name: String!
    brand: String!
            # Optional
    price: Float!
    description: String!
    image: String         # Optional
    status: String!       # pending/approved/rejected
  }

  input PartInput {
    name: String!
    brand: String!
   
    price: Float!
    description: String!
    image: String
  }

  type Query {
    parts: [Part!]!          # Get all parts
    part(id: ID!): Part      # Get part by ID
    rejectedParts: [Part!]!  # ✅ Get all rejected parts
  }

  type Mutation {
    createPart(input: PartInput!): Part             # Create part
    updatePart(id: ID!, input: PartInput!): Part    # Update part info
    updatePartStatus(id: ID!, status: String!): Part # Approve/Reject
    deletePart(id: ID!): Part                        # Return deleted part
  }
`;
