import { HireJob } from "../models/hirejob.model.js";
import { Seller } from "../models/seller.model.js";
import { sendSellerStatusMail } from "../utils/emailService.js";
export const jobResolvers = {
  Query: {
    jobs: async () => await HireJob.find().sort({ createdAt: -1 }),
    job: async (_, { jobId }) => await HireJob.findOne({ jobId }),

    approvedJobs: async (_, { sellerId }) =>
      HireJob.find({ sellerId, status: "approved" }),

    pendingJobs: async (_, { sellerId }) =>
      HireJob.find({ sellerId, status: "pending" }),

    rejectedJobs: async (_, { sellerId }) =>
      HireJob.find({ sellerId, status: "rejected" }),
  },

  Mutation: {
    addJob: async (_, { input }) => {
      const seller = await Seller.findOne({ customId: input.sellerId });
      if (!seller) throw new Error("Seller not found");

      const count = await HireJob.countDocuments({ sellerId: input.sellerId });
      const jobNumber = String(count + 1).padStart(3, "0");
      const jobId = `${seller.customId}J${jobNumber}`;

      const job = new HireJob({
        ...input,
        jobId,
        email: seller.email,
        phoneNumber: seller.phoneNumber,
      });

      return await job.save();
    },

    updateJob: async (_, { jobId, input }) =>
      await HireJob.findOneAndUpdate({ jobId }, input, { new: true }),

    updateStatus: async (_, { jobId, status }) => {
          try {
            const updated = await HireJob.findOneAndUpdate(
              { jobId },
              { status },
              { new: true }
            );
            if (!updated) throw new Error("Job not found");

            const seller = await Seller.findOne({ customId: updated.sellerId });
            if (seller && seller.email) {
              await sendSellerStatusMail({
                to: seller.email,
                productType: "jobs",
                productName: updated.jobName,
                status,
              });
            }

            return {
              ...updated.toObject(),
              sellerInfo: seller
                ? { email: seller.email, phoneNumber: seller.phoneNumber }
                : null,
            };
          } catch (err) {
            console.error("Error updating job status:", err);
            throw new Error("Failed to update job status");
          }
        },


    deleteJob: async (_, { jobId }) =>
      await HireJob.findOneAndDelete({ jobId }),
  },
};
