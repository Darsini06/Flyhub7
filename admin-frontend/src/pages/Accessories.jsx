import React, { useState, useEffect } from "react";
import "../styles/Page.css";

const GRAPHQL_URL = "http://127.0.0.1:5001/graphql"; // Your GraphQL endpoint

function Accessories() {
  const [accessories, setAccessories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // ✅ Fetch accessories from backend GraphQL API
  useEffect(() => {
    const fetchAccessories = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          accessories {
            id
            accessoryId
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
        const response = await fetch(GRAPHQL_URL, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ query }),
        });

        const result = await response.json();

        if (result.errors) {
          setError(result.errors[0].message);
          console.error("GraphQL errors:", result.errors);
        } else {
          const rejectedAccessories = JSON.parse(localStorage.getItem("rejectedAccessories")) || [];
          const filteredAccessories = result.data.accessories.filter(
            (acc) => !rejectedAccessories.some((a) => a.id === acc.id)
          );
          setAccessories(filteredAccessories);
        }
      } catch (err) {
        setError("Network error: " + err.message);
        console.error("Fetch error:", err);
      } finally {
        setLoading(false);
      }
    };

    fetchAccessories();
  }, []);

  // ✅ Approve or reject accessory via GraphQL mutation
  const handleApproval = async (id, status) => {
    const mutation = `
      mutation {
        updateAccessoryStatus(id: "${id}", status: "${status}") {
          id
          accessoryId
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
      const response = await fetch(GRAPHQL_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ query: mutation }),
      });

      const result = await response.json();

      if (result.errors) {
        console.error("GraphQL errors:", result.errors);
      } else {
        const updatedAccessory = result.data.updateAccessoryStatus;

        // ✅ Update state after approval or rejection
        setAccessories((prev) =>
          prev
            .map((acc) =>
              acc.id === id ? { ...acc, status: updatedAccessory.status } : acc
            )
            .filter((acc) => acc.status !== "rejected") // remove rejected from UI
        );

        // ✅ Store rejected accessories in localStorage
        if (status === "rejected") {
          const storedRejected = JSON.parse(localStorage.getItem("rejectedAccessories")) || [];
          if (!storedRejected.find((a) => a.id === updatedAccessory.id)) {
            storedRejected.push(updatedAccessory);
            localStorage.setItem("rejectedAccessories", JSON.stringify(storedRejected));
          }
        }
      }
    } catch (err) {
      console.error("Error updating accessory status:", err);
    }
  };

  if (loading) return <p>Loading accessories...</p>;
  if (error) return <p style={{ color: "red" }}>Error: {error}</p>;

  return (
    <div className="page">
      <h2>🎛️ Accessories Approval Dashboard</h2>
      <div className="drone-cards">
        {accessories.length === 0 && <p>No accessories to approve.</p>}
        {accessories.map((acc) => (
          <div key={acc.id} className="drone-card">
            <img src={acc.image} alt={acc.name} className="drone-image" />
            <h3>{acc.name}</h3>
            <p><strong>Accessory ID:</strong> {acc.accessoryId}</p>
            <p><strong>Brand:</strong> {acc.brand}</p>
            <p><strong>Price:</strong> ${acc.price}</p>
            <p><strong>Quantity:</strong> {acc.quantity}</p>
            <p><strong>Description:</strong> {acc.description}</p>
            <p><strong>Status:</strong> {acc.status}</p>

            {acc.status.toLowerCase() === "pending" && (
              <div className="actions">
                <button onClick={() => handleApproval(acc.id, "approved")}>✅ Approve</button>
                <button onClick={() => handleApproval(acc.id, "rejected")}>❌ Reject</button>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default Accessories;
