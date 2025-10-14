import React, { useState, useEffect } from "react";
import "../styles/Service.css";

const GRAPHQL_URL = "http://127.0.0.1:5001/graphql";

function Services() {
  const [services, setServices] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch services
  useEffect(() => {
    const fetchServices = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          services {
            id
            serviceId
            name
            specificDrone
            experience
            location
            description
            price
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
        const result = await res.json();
        if (result.errors) setError(result.errors[0].message);
        else setServices(result.data.services);
      } catch (err) {
        setError("Network error: " + err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchServices();
  }, []);

  const handleApproval = async (id, status) => {
    const mutation = `
      mutation {
        updateServiceStatus(id: "${id}", status: "${status}") {
          id
          status
        }
      }
    `;

    try {
      const res = await fetch(GRAPHQL_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ query: mutation }),
      });
      const result = await res.json();
      if (result.errors) console.error(result.errors);
      else {
        setServices((prev) =>
          prev
            .map((s) => (s.id === id ? { ...s, status } : s))
            .filter((s) => s.status !== "rejected")
        );
      }
    } catch (err) {
      console.error("Error updating service:", err);
    }
  };

  if (loading) return <p>Loading services...</p>;
  if (error) return <p style={{ color: "red" }}>Error: {error}</p>;

  return (
    <div className="page">
      <h2>🛠 Services Approval Dashboard</h2>
      <div className="service-cards">
        {services.length === 0 && <p>No services to approve.</p>}
        {services.map((service) => (
          <div key={service.id} className="service-card">
            <img src={service.image} alt={service.name} className="drone-image" />
            <h3>{service.name}</h3>
            <p><strong>Service ID:</strong> {service.serviceId}</p>
            <p><strong>Specification:</strong> {service.specificDrone}</p>
            <p><strong>Experience:</strong> {service.experience} years</p>
            <p><strong>Quantity:</strong> {service.quantity}</p>
            <p><strong>Location:</strong> {service.location}</p>
            <p><strong>Price:</strong> ${service.price}</p>
            <p><strong>Description:</strong> {service.description}</p>
            <p><strong>Status:</strong> {service.status}</p>

            {service.status?.toLowerCase() === "pending" && (
              <div className="actions">
                <button onClick={() => handleApproval(service.id, "approved")}>✅ Approve</button>
                <button onClick={() => handleApproval(service.id, "rejected")}>❌ Reject</button>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default Services;
