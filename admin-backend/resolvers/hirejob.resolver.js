import { HireJob } from "../models/hirejob.model.js";

export const jobResolvers = {
  Query: {
    jobs: async () => await HireJob.find().sort({ createdAt: -1 }),
    job: async (_, { id }) => await HireJob.findById(id),
  },
  Mutation: {
    addJob: async (_, { input }) => {
      const lastJob = await HireJob.findOne().sort({ createdAt: -1 });
      let newCustomId = "flyhubh01";
      if (lastJob && lastJob.customId) {
        const lastNumber = parseInt(lastJob.customId.replace("flyhubh", ""), 10);
        newCustomId = `flyhubh${String(lastNumber + 1).padStart(2, "0")}`;
      }
      const job = new HireJob({ ...input, customId: newCustomId });
      return await job.save();
    },
    updateJob: async (_, { id, input }) =>
      await HireJob.findByIdAndUpdate(id, input, { new: true }),
    updateStatus: async (_, { id, status }) =>
      await HireJob.findByIdAndUpdate(id, { status }, { new: true }),
    deleteJob: async (_, { id }) => await HireJob.findByIdAndDelete(id),
  },
};
