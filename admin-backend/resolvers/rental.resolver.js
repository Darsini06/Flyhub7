
// resolvers/rentalResolver.j
import Rental from "../models/rental.js";

export const rentalResolvers = {
  Query: {
    rentals: async () => await Rental.find(),
    rental: async (_, { id }) => await Rental.findById(id),
  },
  Mutation: {
    createRental: async (_, { input }) => {
      const newRental = new Rental(input);
      await newRental.save();
      return newRental;
    },
    updateRentalStatus: async (_, { id, status }) => {
      return await Rental.findByIdAndUpdate(
        id,
        { status },
        { new: true }
      );
    },
    updateRental: async (_, { id, input }) => {
      return await Rental.findByIdAndUpdate(
        id,
        input,
        { new: true }
      );
    },
    deleteRental: async (_, { id }) => {
      return await Rental.findByIdAndDelete(id);
    },
  },
};

