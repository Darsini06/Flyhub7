import React, { useState } from "react";
import "../styles/Services.css";

function Services() {
  // ✅ Sample services data
  const initialServices = [
    {
      id: "1",
      name: "Drone Photography",
      specification: "HD Camera, 30min flight",
      experience: 3,
      location: "New York",
      description: "Professional aerial photography services for events.",
      price: 250,
      image: "data:image/webp;base64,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",
      status: "pending",
    },
    {
      id: "2",
      name: "Garden Landscaping",
      specification: "Lawn design, plant selection",
      experience: 5,
      location: "Los Angeles",
      description: "Transform your garden into a beautiful landscape.",
      price: 500,
      image: "https://via.placeholder.com/300x200.png?text=Garden+Landscaping",
      status: "pending",
    },
    {
      id: "3",
      name: "Home Cleaning",
      specification: "Deep cleaning, sanitization",
      experience: 2,
      location: "Chicago",
      description: "Reliable home cleaning service with attention to detail.",
      price: 100,
      image: "https://via.placeholder.com/300x200.png?text=Home+Cleaning",
      status: "pending",
    },
  ];

  const [services, setServices] = useState(initialServices);

  // Approve or reject service locally
  const handleApproval = (id, status) => {
    setServices((prev) =>
      prev
        .map((service) =>
          service.id === id ? { ...service, status } : service
        )
        .filter((service) => service.status !== "rejected") // remove rejected
    );
  };

  return (
    <div className="services">
      <h2>🛠 Services Approval Dashboard</h2>
      <div className="service-cards">
        {services.length === 0 && <p>No services to approve.</p>}
        {services.map((service) => (
          <div key={service.id} className="service-card">
            <img src={service.image} alt={service.name} className="service-image" />
            <h3>{service.name}</h3>
            <p><strong>Specification:</strong> {service.specification}</p>
            <p><strong>Experience:</strong> {service.experience} years</p>
            <p><strong>Location:</strong> {service.location}</p>
            <p><strong>Price:</strong> ${service.price}</p>
            <p><strong>Description:</strong> {service.description}</p>
            <p><strong>Status:</strong> {service.status}</p>

            {service.status.toLowerCase() === "pending" && (
              <div className="actions">
                <button onClick={() => handleApproval(service.id, "approved")}>
                  ✅ Approve
                </button>
                <button onClick={() => handleApproval(service.id, "rejected")}>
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

export default Services;
