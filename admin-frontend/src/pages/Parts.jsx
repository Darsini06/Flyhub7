import React, { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom";
import "../styles/Parts.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function Parts() {
  const navigate = useNavigate();
  const [parts, setParts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch all pending parts
  const fetchParts = async () => {
    setLoading(true);
    setError(null);

    const query = `
      query GetParts {
        parts {
          partId
          name
          brand
          price
          description
          image
          quantity
          status
        }
      }
    `;

    try {
      const res = await fetch(GRAPHQL_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ query }),
      });

      if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);

      const result = await res.json();

      if (result.errors) {
        setError(result.errors[0].message);
        setParts([]);
        return;
      }

      const pendingParts = result.data.parts.filter(
        (p) => p.status.toLowerCase() === "pending"
      );
      setParts(pendingParts);
      console.log("Fetched pending parts:", pendingParts);
    } catch (err) {
      console.error("Fetch error:", err);
      setError("Network error: " + err.message);
      setParts([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchParts();
  }, []);

  // Approve or Reject a part using GraphQL variables (safe)
  const handleApproval = async (partId, newStatus) => {
    console.log(`Updating part ${partId} to ${newStatus}`);

    const mutation = `
      mutation UpdatePartStatus($partId: String!, $status: String!) {
        updatePartStatus(partId: $partId, status: $status) {
          partId
          status
        }
      }
    `;

    try {
      const res = await fetch(GRAPHQL_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          query: mutation,
          variables: { partId, status: newStatus },
        }),
      });

      if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);

      const result = await res.json();
      console.log("Mutation result:", result);

      if (result.errors) {
        alert(`Error updating part: ${result.errors[0].message}`);
        return;
      }

      const updatedPart = result.data.updatePartStatus;

      // Remove from pending list
      setParts((prevParts) =>
        prevParts.filter((p) => p.partId !== updatedPart.partId)
      );

      alert(`Part ${newStatus} successfully!`);

      // Navigate based on status
      setTimeout(() => {
        if (newStatus.toLowerCase() === "approved") navigate("/approval");
        else if (newStatus.toLowerCase() === "rejected") navigate("/rejected");
      }, 500);
    } catch (err) {
      console.error("Error updating part:", err);
      alert(`Network error: ${err.message}`);
    }
  };

  if (loading) return <p>Loading parts...</p>;
  if (error) return <p style={{ color: "red" }}>Error: {error}</p>;

  return (
    <div className="page">
      <h2>🛠 Parts Approval Dashboard</h2>
      <div className="parts-cards">
        {parts.length === 0 && <p>No parts to approve.</p>}
        {parts.map((part) => (
          <div key={part.partId} className="part-card">
            {part.image ? (
              <img src={part.image} alt={part.name} className="part-image" />
            ) : (
              <div className="part-image placeholder">No Image</div>
            )}
            <h3>{part.name}</h3>
            <p><strong>Part ID:</strong> {part.partId}</p>
            <p><strong>Brand:</strong> {part.brand}</p>
            <p><strong>Price:</strong> ₹{part.price}</p>
            <p><strong>Quantity:</strong> {part.quantity}</p>
            <p><strong>Description:</strong> {part.description}</p>
            <p><strong>Status:</strong> {part.status}</p>

            {part.status.toLowerCase() === "pending" && (
              <div className="actions">
                <button
                  onClick={() => handleApproval(part.partId, "approved")}
                  disabled={loading}
                >
                  ✅ Approve
                </button>
                <button
                  onClick={() => handleApproval(part.partId, "rejected")}
                  disabled={loading}
                >
                  ❌ Reject
                </button>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default Parts;
