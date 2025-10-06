 import express from "express";
 import dotenv from "dotenv";
 import cors from "cors";
 import { ApolloServer } from "apollo-server-express";

 import connectDB from "./config/db.js"; // Import DB connection
 import { droneTypeDefs } from "./schema/drone.schema.js";
 import { droneResolvers } from "./resolvers/drone.resolver.js";

 import { partTypeDefs } from "./schema/parts.schema.js"; // Part typeDefs
 import { partResolvers } from "./resolvers/parts.resolver.js"; // Part resolvers

 dotenv.config();

 const PORT = process.env.PORT || 4000;

 const startServer = async () => {
   try {
     const app = express();

     // Middleware
     app.use(cors());
     app.use(express.json());
     app.use("/uploads", express.static("uploads"));

     // Connect to MongoDB
     await connectDB();

     // Apollo Server
     const server = new ApolloServer({
       typeDefs: [droneTypeDefs,partTypeDefs],
       resolvers: [droneResolvers,partResolvers],

     });

     await server.start();
     server.applyMiddleware({ app, path: "/graphql" });

     app.listen(PORT, "0.0.0.0", () => {
       console.log(`🚀 Server running at http://127.0.0.1:${PORT}${server.graphqlPath}`);
     });
   } catch (err) {
     console.error("Server startup error:", err);
   }
 };

 startServer();
