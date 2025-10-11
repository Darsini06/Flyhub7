import React, { useEffect, useState } from "react";
import { ApolloClient, InMemoryCache, HttpLink, gql } from "@apollo/client";

const BACKEND_URL = "http://192.168.1.110:5001/graphql";

const client = new ApolloClient({
  link: new HttpLink({ uri: BACKEND_URL }),
  cache: new InMemoryCache(),
});

export default function SellerApprovalPanel() {
  const [pendingSellers, setPendingSellers] = useState([]);
  const [approvedSellers, setApprovedSellers] = useState([]);
  const [rejectedSellers, setRejectedSellers] = useState([]);
  const [loading, setLoading] = useState(false);
  const [mutatingId, setMutatingId] = useState(null);

  const GET_SELLERS = gql`
    query GetSellers {
      getSellers {
        customId
        name
        companyName
        PANnumber
        gstNumber
        email
        phoneNumber
        status
      }
    }
  `;

  const CHANGE_STATUS = gql`
    mutation ChangeSellerStatus($customId: ID!, $status: String!) {
      changeSellerStatus(customId: $customId, status: $status) {
        customId
        status
      }
    }
  `;

  const DELETE_SELLER = gql`
    mutation DeleteSeller($customId: ID!) {
      deleteSeller(customId: $customId) {
        customId
      }
    }
  `;

  const fetchSellers = async () => {
    setLoading(true);
    try {
      const { data } = await client.query({
        query: GET_SELLERS,
        fetchPolicy: "no-cache",
      });
      const all = data?.getSellers || [];
      setPendingSellers(all.filter((s) => s.status === "pending"));
      setApprovedSellers(all.filter((s) => s.status === "approved"));
      setRejectedSellers(all.filter((s) => s.status === "rejected"));
    } catch (err) {
      console.error(err);
      alert("Failed to fetch sellers");
    } finally {
      setLoading(false);
    }
  };

  const getIdentifier = (seller) => seller.customId || seller._id;

  // ✅ Optimistic status change
  const handleStatusChange = async (id, newStatus) => {
    setMutatingId(id);

    // 1️⃣ Optimistically update UI
    const allSellers = [
      ...pendingSellers,
      ...approvedSellers,
      ...rejectedSellers,
    ];
    const seller = allSellers.find((s) => getIdentifier(s) === id);
    if (!seller) return;

    const oldStatus = seller.status;
    seller.status = newStatus;

    const updateUI = () => {
      setPendingSellers(allSellers.filter((s) => s.status === "pending"));
      setApprovedSellers(allSellers.filter((s) => s.status === "approved"));
      setRejectedSellers(allSellers.filter((s) => s.status === "rejected"));
    };

    updateUI();

    try {
      const { data } = await client.mutate({
        mutation: CHANGE_STATUS,
        variables: { customId: id, status: newStatus },
      });

      // 2️⃣ Update seller's customId if approved
      if (newStatus === "approved" && data.changeSellerStatus.customId) {
        seller.customId = data.changeSellerStatus.customId;
        updateUI();
      }
    } catch (err) {
      console.error(err);
      alert("Failed to update status. Reverting changes.");
      seller.status = oldStatus;
      updateUI();
    } finally {
      setMutatingId(null);
    }
  };

  // ✅ Optimistic delete
  const handleDelete = async (id) => {
    if (!window.confirm("Are you sure you want to delete this seller?")) return;
    setMutatingId(id);

    // Optimistically remove from UI
    const allSellers = [
      ...pendingSellers,
      ...approvedSellers,
      ...rejectedSellers,
    ];
    const remaining = allSellers.filter((s) => getIdentifier(s) !== id);
    setPendingSellers(remaining.filter((s) => s.status === "pending"));
    setApprovedSellers(remaining.filter((s) => s.status === "approved"));
    setRejectedSellers(remaining.filter((s) => s.status === "rejected"));

    try {
      await client.mutate({
        mutation: DELETE_SELLER,
        variables: { customId: id },
      });
    } catch (err) {
      console.error(err);
      alert("Failed to delete seller. Restoring.");
      await fetchSellers();
    } finally {
      setMutatingId(null);
    }
  };

  useEffect(() => {
    fetchSellers();
  }, []);

  const renderTable = (title, sellers) => (
    <div style={{ marginBottom: 30 }}>
      <h2>{title}</h2>
      <table border="1" cellPadding="6" width="100%">
        <thead style={{ background: "#f0f0f0" }}>
          <tr>
            <th>Identifier</th>
            <th>Company</th>
            <th>PAN</th>
            <th>GST</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Status</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {sellers.length === 0 ? (
            <tr>
              <td colSpan="8" align="center">
                No sellers found
              </td>
            </tr>
          ) : (
            sellers.map((s) => {
              const idForOps = getIdentifier(s);
              return (
                <tr key={idForOps}>
                  <td>{s.customId || s._id}</td>
                  <td>{s.companyName}</td>
                  <td>{s.PANnumber}</td>
                  <td>{s.gstNumber || "-"}</td>
                  <td>{s.email}</td>
                  <td>{s.phoneNumber}</td>
                  <td>{s.status}</td>
                  <td>
                    {s.status === "pending" && (
                      <>
                        <button
                          onClick={() => handleStatusChange(idForOps, "approved")}
                          disabled={mutatingId === idForOps}
                          style={{
                            background: "green",
                            color: "#fff",
                            marginRight: 5,
                            padding: "5px 10px",
                          }}
                        >
                          Approve
                        </button>
                        <button
                          onClick={() => handleStatusChange(idForOps, "rejected")}
                          disabled={mutatingId === idForOps}
                          style={{
                            background: "orange",
                            color: "#fff",
                            marginRight: 5,
                            padding: "5px 10px",
                          }}
                        >
                          Reject
                        </button>
                      </>
                    )}
                    {s.status !== "pending" && (
                      <button
                        onClick={() => handleStatusChange(idForOps, "pending")}
                        disabled={mutatingId === idForOps}
                        style={{
                          background: "blue",
                          color: "#fff",
                          marginRight: 5,
                          padding: "5px 10px",
                        }}
                      >
                        Revert
                      </button>
                    )}
                    <button
                      onClick={() => handleDelete(idForOps)}
                      disabled={mutatingId === idForOps}
                      style={{
                        background: "red",
                        color: "#fff",
                        padding: "5px 10px",
                      }}
                    >
                      Delete
                    </button>
                  </td>
                </tr>
              );
            })
          )}
        </tbody>
      </table>
    </div>
  );

  return (
    <div style={{ padding: 20 }}>
      <h1>Seller Approval Panel</h1>
      <div style={{ display: "flex", gap: 20, marginBottom: 20 }}>
        <span>⏳ Pending: {pendingSellers.length}</span>
        <span>✅ Approved: {approvedSellers.length}</span>
        <span>❌ Rejected: {rejectedSellers.length}</span>
      </div>
      {loading ? (
        <p>Loading sellers...</p>
      ) : (
        <>
          {renderTable("Pending Sellers", pendingSellers)}
          {renderTable("Approved Sellers", approvedSellers)}
          {renderTable("Rejected Sellers", rejectedSellers)}
        </>
      )}
    </div>
  );
}