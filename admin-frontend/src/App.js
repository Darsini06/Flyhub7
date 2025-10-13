// src/App.js
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
 import Layout from "./components/Layout";
import Dashboard from "./components/Dashboard";
import Users from "./pages/Users";
import Reports from "./pages/Reports";
import Parts from "./pages/Parts";
import Accessories from "./pages/Accessories";
import Approval from "./pages/Approval";
import Rejected from "./pages/Rejected";
import Settings from "./pages/Settings";
import Regulatory from "./pages/Regulatory";
import Services from "./pages/Services";
import SellerApproval from "./pages/SellerApprove";


import "./App.css";

export default function App() {
  return (
    <Router>
      <Layout>
        <Routes>
          <Route path="/" element={<Dashboard />} />
          <Route path="/users" element={<Users />} />
          <Route path="/reports" element={<Reports />} />
          <Route path="/parts" element={<Parts />} />
          <Route path="/accessories" element={<Accessories />} />
           <Route path="/approval" element={<Approval />} />
          <Route path="/rejected" element={<Rejected />} />
           <Route path="/regulatory" element={<Regulatory />} />
            <Route path="/services" element={<Services />} />

          <Route path="/settings" element={<Settings />} />
          <Route path="/seller" element={<SellerApproval />} />
        </Routes>
      </Layout>
    </Router>
  );
}