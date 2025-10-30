import dotenv from "dotenv";
dotenv.config(); // Must be the first line of code

import express from "express";
import cors from "cors";
import { ApolloServer } from "apollo-server-express";
import { graphqlUploadExpress } from "graphql-upload";
import connectDB from "./config/db.js";
import path from "path";

// ================== Import All Modules ==================
import { droneTypeDefs } from "./schema/drone.schema.js";
import { droneResolvers } from "./resolvers/drone.resolver.js";
import { partTypeDefs } from "./schema/parts.schema.js";
import { partResolvers } from "./resolvers/parts.resolver.js";
import { accessoryTypeDefs } from "./schema/accessories.schema.js";
import { accessoryResolvers } from "./resolvers/accessories.resolver.js";
import { sellerTypeDefs } from "./schema/seller.schema.js";
import { sellerResolvers } from "./resolvers/seller.resolver.js";
import { serviceTypeDefs } from "./schema/service.schema.js";
import { serviceResolvers } from "./resolvers/service.resolver.js";
import { rentalTypeDefs } from "./schema/rental.schema.js";
import { rentalResolvers } from "./resolvers/rental.resolver.js";
import jobTypeDefs from "./schema/hirejob.schema.js";
import { jobResolvers } from "./resolvers/hirejob.resolver.js";
import hirePilotTypeDefs from "./schema/hirepilots.schema.js";
import hirePilotResolvers from "./resolvers/hirepilots.resolver.js";
import { orderTypeDefs } from "./schema/order.schema.js";
import { orderResolvers } from "./resolvers/order.resolver.js";
import { returnTypeDefs } from "./schema/returnRequest.schema.js";
import { returnResolvers } from "./resolvers/returnRequest.resolver.js";
import { userTypeDefs } from "./schema/user.schema.js";
import { userResolvers } from "./resolvers/user.resolver.js";
import rentalBookingTypeDefs from "./schema/Buyer_booking_Pilot_rental.schema.js";
import rentalBookingResolvers from "./resolvers/Buyer_booking_Pilot_rental.resolver.js";
import dronerentalBookingTypeDefs from "./schema/Buyer_booking_Drone_rental.schema.js";
import droneRentalBookingResolvers from "./resolvers/Buyer_booking_Drone_rental.resolver.js";
// ========================================================
// Import regulatory schema + resolvers
//import { regulatoryResolvers } from "./resolvers/regulatory.resolver.js";
//import { regulatoryTypeDefs } from "./schema/regulatory.schema.js";
const PORT = process.env.PORT || 5001;

// ================== Start Server ==================
const startServer = async () => {
  try {
    const app = express();

    app.use(cors());
    app.use(express.json());

    app.use(
      graphqlUploadExpress({
        maxFileSize: 10_000_000, // 10MB
        maxFiles: 5,
      })
    );

    app.use("/uploads", express.static(path.join(process.cwd(), "uploads")));

    await connectDB();

    const server = new ApolloServer({
      typeDefs: [
        userTypeDefs,
        droneTypeDefs,
        partTypeDefs,
        accessoryTypeDefs,
        sellerTypeDefs,
        serviceTypeDefs,
        rentalTypeDefs,
        jobTypeDefs,
        hirePilotTypeDefs,
        orderTypeDefs,
        returnTypeDefs,
        rentalBookingTypeDefs,
        dronerentalBookingTypeDefs,

      ],
      resolvers: [
        userResolvers,
        droneResolvers,
        partResolvers,
        accessoryResolvers,
        sellerResolvers,
        serviceResolvers,
        rentalResolvers,
        jobResolvers,
        hirePilotResolvers,
        orderResolvers,
        returnResolvers,
        rentalBookingResolvers,
        droneRentalBookingResolvers,

      ],
      uploads: false,
    });

    await server.start();
    server.applyMiddleware({ app, path: "/graphql" });

    app.listen(PORT, "0.0.0.0", () => {
      console.log(`🚀 Server running at http://192.168.1.110:${PORT}${server.graphqlPath}`);
    });
  } catch (err) {
    console.error("❌ Server startup error:", err);
  }
};

startServer();
