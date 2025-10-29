import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import User from "../models/user.js";

export const userResolvers = {
  Query: {
    users: async () => await User.find(),
    user: async (_, { id }) => await User.findById(id),
  },

  Mutation: {
    // 🟢 Signup / Create
    signup: async (_, { name, email, password }) => {
      const existingUser = await User.findOne({ email });
      if (existingUser) throw new Error("User already exists with this email.");

      const hashedPassword = await bcrypt.hash(password, 10);
      const user = new User({ name, email, password: hashedPassword });
      await user.save();

      const token = jwt.sign(
        { userId: user.id, email: user.email },
        process.env.JWT_SECRET,
        { expiresIn: "1d" }
      );

      return {
        id: user.id,
        buyerId: user.buyerId,
        name: user.name,
        email: user.email,
        token,
      };
    },

    // 🔵 Login
    login: async (_, { email, password }) => {
      const user = await User.findOne({ email });
      if (!user) throw new Error("User not found.");

      const isPasswordValid = await bcrypt.compare(password, user.password);
      if (!isPasswordValid) throw new Error("Invalid password.");

      const token = jwt.sign(
        { userId: user.id, email: user.email },
        process.env.JWT_SECRET,
        { expiresIn: "1d" }
      );

      return {
        id: user.id,
        buyerId: user.buyerId,
        name: user.name,
        email: user.email,
        token,
      };
    },

    // ✏️ Update User
    updateUser: async (_, { buyerId, name, email, password }) => {
      const updateData = {};
      if (name) updateData.name = name;
      if (email) updateData.email = email;
      if (password) updateData.password = await bcrypt.hash(password, 10);

      const updatedUser = await User.findOneAndUpdate(
        { buyerId },
        updateData,
        { new: true }
      );

      if (!updatedUser) throw new Error(`User with buyerId ${buyerId} not found.`);
      return updatedUser;
    }, // <-- COMMA IS REQUIRED HERE

    // 🗑 Delete User
    deleteUser: async (_, { buyerId }) => {
      const deletedUser = await User.findOneAndDelete({ buyerId });
      if (!deletedUser) throw new Error(`User with buyerId ${buyerId} not found.`);
      return `User with buyerId ${buyerId} deleted successfully.`;
    },
  },
  }
