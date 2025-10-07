// src/components/Layout.jsx
import React from "react";
import Sidebar from "./Sidebar";
import "../styles/Layout.css";

function Layout({ children }) {
  return (
    <div className="layout">
      <Sidebar />
      <main className="content">
        {children}
      </main>
    </div>
  );
}

export default Layout;