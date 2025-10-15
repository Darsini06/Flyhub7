import express from "express";
import dotenv from "dotenv";
import cors from "cors";
import { ApolloServer } from "apollo-server-express";
import connectDB from "./config/db.js";

// Drone modules
import { droneTypeDefs } from "./schema/drone.schema.js";
import { droneResolvers } from "./resolvers/drone.resolver.js";

// Parts modules
import { partTypeDefs } from "./schema/parts.schema.js";
import { partResolvers } from "./resolvers/parts.resolver.js";

// Accessories modules
import { accessoryTypeDefs } from "./schema/accessories.schema.js";
import { accessoryResolvers } from "./resolvers/accessories.resolver.js";

// Seller/User modules
import { sellerTypeDefs } from "./schema/seller.schema.js";
import { sellerResolvers } from "./resolvers/seller.resolver.js";

// Rental/Service modules
import { serviceTypeDefs } from "./schema/service.schema.js";
import { serviceResolvers } from "./resolvers/service.resolver.js";

// Rental modules
import { rentalTypeDefs } from "./schema/rental.schema.js";
import { rentalResolvers } from "./resolvers/rental.resolver.js";

// ✅ Hire Job modules (New)
import jobTypeDefs from "./schema/hirejob.schema.js";
import jobResolvers from "./resolvers/hirejob.resolver.js";

dotenv.config();

const PORT = process.env.PORT || 5001;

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
      typeDefs: [
        droneTypeDefs,
        partTypeDefs,
        accessoryTypeDefs,
        sellerTypeDefs,
        serviceTypeDefs,
        rentalTypeDefs,
        jobTypeDefs, // ✅ Added Job TypeDefs
      ],
      resolvers: [
        droneResolvers,
        partResolvers,
        accessoryResolvers,
        sellerResolvers,
        serviceResolvers,
        rentalResolvers,
        jobResolvers, // ✅ Added Job Resolvers
      ],
    });

    await server.start();
    server.applyMiddleware({ app, path: "/graphql" });

    app.listen(PORT, "0.0.0.0", () => {
      console.log(
        `🚀 Server running at http://127.0.0.1:${PORT}${server.graphqlPath}`
      );
    });
  } catch (err) {
    console.error("❌ Server startup error:", err);
  }
};

// Start the server
startServer();
