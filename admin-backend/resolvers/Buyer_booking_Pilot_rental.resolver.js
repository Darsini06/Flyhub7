import PilotRental from "../models/Buyer_booking_Pilot_rental.model.js";
import HirePilot from "../models/hirepilots.model.js"; // used only for optional existence checks

// Helper: build a match object safely with lowercasing for known fields
const buildMatch = (base = {}) => {
  const match = { ...base };
  if (typeof match.status === "string") match.status = match.status.toLowerCase();
  if (typeof match.paymentStatus === "string") match.paymentStatus = match.paymentStatus.toLowerCase();
  return match;
};

const rentalBookingResolvers = {
  Query: {
    getAllPilotRentals: async () => {
      return PilotRental.aggregateWithPilotByRentalId({}, { createdAt: -1 });
    },
    getPilotRentalsByStatus: async (_, { status }) => {
      const valid = ["pending", "confirmed", "cancelled"];
      if (!valid.includes(String(status).toLowerCase())) throw new Error("Invalid status");
      return PilotRental.aggregateWithPilotByRentalId(buildMatch({ status }));
    },
    getPilotRentalsByPaymentStatus: async (_, { paymentStatus }) => {
      const valid = ["pending", "failed", "completed"];
      if (!valid.includes(String(paymentStatus).toLowerCase())) throw new Error("Invalid payment status");
      return PilotRental.aggregateWithPilotByRentalId(buildMatch({ paymentStatus }));
    },
    getPilotRentalById: async (_, { pilot_rental_id }) => {
      const docs = await PilotRental.aggregateWithPilotByRentalId({ pilot_rental_id });
      if (!docs?.length) throw new Error(`Pilot rental with ID ${pilot_rental_id} not found`);
      return docs[0];
    },
    getPendingRentals: async () => {
      return PilotRental.aggregateWithPilotByRentalId({ status: "pending" });
    },
    getConfirmedRentals: async () => {
      return PilotRental.aggregateWithPilotByRentalId({ status: "confirmed" });
    },
    getCancelledRentals: async () => {
      return PilotRental.aggregateWithPilotByRentalId({ status: "cancelled" });
    },
    getCompletedPaymentRentals: async () => {
      return PilotRental.aggregateWithPilotByRentalId({ paymentStatus: "completed" });
    },
  },

  Mutation: {
    // If pilot_rental_id is passed and equals a real HirePilot.pilotId, the join will succeed.
 createPilotRental: async (
    _,
    { name, email, phone, location, amount, rentalDate, rentalPeriod, pilotId }
  ) => {
    // 1) ensure pilot exists for this pilotId
    const pilot = await HirePilot.findOne({ pilotId :pilotId }).select("_id");
    if (!pilot) {
      throw new Error("Pilot not found with the provided pilotId");
    }

    // 2) create rental with pilotId stored; pilot_rental_id will auto-generate if not provided
    const doc = await PilotRental.create({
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
      pilotId, // critical: keep the external pilot identifier
    });

    // 3) return with pilot details via aggregation
    const [withPilot] = await PilotRental.aggregateWithPilotByRentalId({
      pilot_rental_id: doc.pilot_rental_id,
    });
    return withPilot;
    },

    updatePilotRentalContact: async (_, { pilot_rental_id, phone, location }) => {
      const patch = {};
      if (phone) patch.phone = phone;
      if (location) patch.location = location;
      if (!Object.keys(patch).length) throw new Error("At least one field (phone or location) is required");

      const updated = await PilotRental.findOneAndUpdate(
        { pilot_rental_id },
        { $set: patch },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Pilot rental with ID ${pilot_rental_id} not found`);
      const [withPilot] = await PilotRental.aggregateWithPilotByRentalId({ pilot_rental_id });
      return withPilot;
    },

    updatePilotRentalStatus: async (_, { pilot_rental_id, status }) => {
      const valid = ["pending", "confirmed", "cancelled"];
      if (!valid.includes(String(status).toLowerCase())) throw new Error("Invalid status");
      const updated = await PilotRental.findOneAndUpdate(
        { pilot_rental_id },
        { $set: { status: status.toLowerCase() } },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Pilot rental with ID ${pilot_rental_id} not found`);
      const [withPilot] = await PilotRental.aggregateWithPilotByRentalId({ pilot_rental_id });
      return withPilot;
    },

    updatePaymentStatus: async (_, { pilot_rental_id, paymentStatus }) => {
      const valid = ["pending", "failed", "completed"];
      if (!valid.includes(String(paymentStatus).toLowerCase())) throw new Error("Invalid payment status");
      const updated = await PilotRental.findOneAndUpdate(
        { pilot_rental_id },
        { $set: { paymentStatus: paymentStatus.toLowerCase() } },
        { new: true, runValidators: true }
      );
      if (!updated) throw new Error(`Pilot rental with ID ${pilot_rental_id} not found`);
      const [withPilot] = await PilotRental.aggregateWithPilotByRentalId({ pilot_rental_id });
      return withPilot;
    },

    deletePilotRental: async (_, { pilot_rental_id }) => {
      const deleted = await PilotRental.findOneAndDelete({ pilot_rental_id });
      if (!deleted) throw new Error(`Pilot rental with ID ${pilot_rental_id} not found`);
      // Return the deleted doc (without re-lookup since it no longer exists)
      return {
        ...deleted.toObject(),
        pilot: null,
      };
    },
  },
};

export default rentalBookingResolvers;