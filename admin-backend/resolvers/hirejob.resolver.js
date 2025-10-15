import HireJob from "../models/hirejob.model.js";

const jobResolvers = {
  Query: {
    jobs: async () => {
      return await HireJob.find().sort({ createdAt: -1 });
    },
    job: async (_, { id }) => {
      return await HireJob.findById(id);
    },
  },

  Mutation: {
    addJob: async (_, { job }) => {
      // Find the last job to generate next customId
      const lastJob = await HireJob.findOne().sort({ createdAt: -1 });

      let newCustomId = "flyhubh01";
      if (lastJob && lastJob.customId) {
        const lastNumber = parseInt(lastJob.customId.replace("flyhubh", ""), 10);
        const nextNumber = lastNumber + 1;
        const formattedNumber = String(nextNumber).padStart(2, "0");
        newCustomId = `flyhubh${formattedNumber}`;
      }

      const newJob = new HireJob({
        ...job,
        customId: newCustomId,
      });

      return await newJob.save();
    },

    updateJob: async (_, { id, job }) => {
      return await HireJob.findByIdAndUpdate(id, job, { new: true });
    },

    updateStatus: async (_, { id, status }) => {
      return await HireJob.findByIdAndUpdate(id, { status }, { new: true });
    },

    deleteJob: async (_, { id }) => {
      return await HireJob.findByIdAndDelete(id);
    },
  },
};

export default jobResolvers;
