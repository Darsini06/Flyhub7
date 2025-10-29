import DroneRental from "../models/Buyer_booking_Drone_rental.model.js";
import {Rental} from "../models/seller_drone_rental.js"; // exists in seller side listing

// Helper to safely lowercase match fields
const buildMatch = (base = {}) => {
  const match = { ...base };
  if (typeof match.status === "string") match.status = match.status.toLowerCase();
  if (typeof match.paymentStatus === "string") match.paymentStatus = match.paymentStatus.toLowerCase();
  return match;
};

const droneRentalBookingResolvers = {
  Query: {
    // GET ALL
    getAllDroneRentals: async () => {
      return DroneRental.aggregateWithDroneByRentalId({}, { createdAt: -1 });
    },

    // GET BY STATUS
    getDroneRentalsByStatus: async (_, { status }) => {
      const valid = ["pending", "confirmed", "cancelled"];
      if (!valid.includes(String(status).toLowerCase())) throw new Error("Invalid status");
      return DroneRental.aggregateWithDroneByRentalId(buildMatch({ status }));
    },

    // GET BY PAYMENT STATUS
    getDroneRentalsByPaymentStatus: async (_, { paymentStatus }) => {
      const valid = ["pending", "failed", "completed"];
      if (!valid.includes(String(paymentStatus).toLowerCase())) throw new Error("Invalid payment status");
      return DroneRental.aggregateWithDroneByRentalId(buildMatch({ paymentStatus }));
    },

    // GET ONE BY ID
    getDroneRentalById: async (_, { drone_rental_id }) => {
      const docs = await DroneRental.aggregateWithDroneByRentalId({ drone_rental_id });
      if (!docs?.length) throw new Error(`Drone rental with ID ${drone_rental_id}not found`);
      return docs[0];
    },

    // QUICK FILTER GETS
    getPendingDroneRentals: async () => {
      return DroneRental.aggregateWithDroneByRentalId({ status: "pending" });
    },
    getConfirmedDroneRentals: async () => {
      return DroneRental.aggregateWithDroneByRentalId({ status: "confirmed" });
    },
    getCancelledDroneRentals: async () => {
      return DroneRental.aggregateWithDroneByRentalId({ status: "cancelled" });
    },
    getCompletedDronePaymentRentals: async () => {
      return DroneRental.aggregateWithDroneByRentalId({ paymentStatus: "completed" });
    },
  },

  Mutation: {
    createDroneRental: async (
      _,
      { name, email, phone, location, amount, rentalDate, rentalPeriod, rentalId }
    ) => {
      const drone = await Rental.findOne({ rentalId:rentalId}).select("_id");
      if (!drone) throw new Error("Drone not found with the provided rentalId");

      const doc = await DroneRental.create({
        name,
        email,
        phone,
        location,
        amount,
        rentalDate: new Date(rentalDate),
        rentalPeriod: {
          startDate: new Date(rentalPeriod.startDate),
          endDate: new Date(rentalPeriod.endDate),
        },
        rentalId,
      });

      const [withDrone] = await DroneRental.aggregateWithDroneByRentalId({
        drone_rental_id: doc.drone_rental_id,
      });
      return withDrone;
    },

    updateDroneRentalContact: async (_, { drone_rental_id, phone, location }) => {
      const patch = {};
      if (phone) patch.phone = phone;
      if (location) patch.location = location;
      if (!Object.keys(patch).length) throw new Error("At least one field (phone or location) is required");

      const updated = await DroneRental.findOneAndUpdate(
        { drone_rental_id },
        { $set: patch },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Drone rental with ID ${drone_rental_id} not found`);

      const [withDrone] = await DroneRental.aggregateWithDroneByRentalId({ drone_rental_id });
      return withDrone;
    },

    updateDroneRentalStatus: async (_, { drone_rental_id, status }) => {
      const valid = ["pending", "confirmed", "cancelled"];
      if (!valid.includes(String(status).toLowerCase())) throw new Error("Invalid status");

      const updated = await DroneRental.findOneAndUpdate(
        { drone_rental_id },
        { $set: { status: status.toLowerCase() } },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Drone rental with ID ${drone_rental_id} not found`);

      const [withDrone] = await DroneRental.aggregateWithDroneByRentalId({ drone_rental_id });
      return withDrone;
    },

    updateDronePaymentStatus: async (_, { drone_rental_id, paymentStatus }) => {
      const valid = ["pending", "failed", "completed"];
      if (!valid.includes(String(paymentStatus).toLowerCase())) throw new Error("Invalid payment status");

      const updated = await DroneRental.findOneAndUpdate(
        { drone_rental_id },
        { $set: { paymentStatus: paymentStatus.toLowerCase() } },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Drone rental with ID ${drone_rental_id} not found`);

      const [withDrone] = await DroneRental.aggregateWithDroneByRentalId({ drone_rental_id });
      return withDrone;
    },

    deleteDroneRental: async (_, { drone_rental_id }) => {
      const deleted = await DroneRental.findOneAndDelete({ drone_rental_id });
      if (!deleted) throw new Error(`Drone rental with ID ${drone_rental_id} not found`);

      return { ...deleted.toObject(), drone: null };
    },
  },
};

export default droneRentalBookingResolvers;