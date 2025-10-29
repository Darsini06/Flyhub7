// // import React, { useState, useEffect } from "react";
// // import "../styles/Rental.css";
// //
// // const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
// //
// // function Rentals() {
// //   const [rentals, setRentals] = useState([]);
// //   const [loading, setLoading] = useState(true);
// //   const [error, setError] = useState(null);
// //
// //   // Fetch rentals from backend
// //   useEffect(() => {
// //     const fetchRentals = async () => {
// //       setLoading(true);
// //       setError(null);
// //
// //       const query = `
// //         query {
// //           rentals {
// //             rentalId
// //             name
// //             brand
// //             location
// //             pricePerHour
// //             pricePerDay
// //             description
// //             quantity
// //             image
// //             status
// //             sellerId
// //             sellerInfo {
// //               email
// //               phoneNumber
// //             }
// //           }
// //         }
// //       `;
// //
// //       try {
// //         const res = await fetch(GRAPHQL_URL, {
// //           method: "POST",
// //           headers: { "Content-Type": "application/json" },
// //           body: JSON.stringify({ query }),
// //         });
// //
// //         const result = await res.json();
// //         if (result.errors) setError(result.errors[0].message);
// //         else setRentals(result.data.rentals);
// //       } catch (err) {
// //         setError("Network error: " + err.message);
// //       } finally {
// //         setLoading(false);
// //       }
// //     };
// //
// //     fetchRentals();
// //   }, []);
// //
// //   // Approve / Reject handler
// //   const handleApproval = async (rentalId, status) => {
// //     const mutation = `
// //       mutation {
// //         updateRentalStatus(rentalId: "${rentalId}", status: "${status}") {
// //           rentalId
// //           status
// //         }
// //       }
// //     `;
// //
// //     try {
// //       const res = await fetch(GRAPHQL_URL, {
// //         method: "POST",
// //         headers: { "Content-Type": "application/json" },
// //         body: JSON.stringify({ query: mutation }),
// //       });
// //
// //       const result = await res.json();
// //       if (result.errors) console.error(result.errors);
// //       else {
// //         setRentals((prev) =>
// //           prev.map((r) => (r.rentalId === rentalId ? { ...r, status } : r))
// //         );
// //       }
// //     } catch (err) {
// //       console.error("Error updating rental:", err);
// //     }
// //   };
// //
// //   if (loading) return <p className="loading">Loading rentals...</p>;
// //   if (error) return <p className="error">Error: {error}</p>;
// //
// //   return (
// //     <div className="rentals-page">
// //       <h2>🚁 Rentals Approval Dashboard</h2>
// //       <div className="rentals-grid">
// //         {rentals.length === 0 && <p>No rentals to approve.</p>}
// //         {rentals.map((rental) => (
// //           <div key={rental.rentalId} className="rental-card">
// //             <img src={rental.image} alt={rental.name} className="drone-image" />
// //             <h3>{rental.name}</h3>
// //             <p><strong>Rental ID:</strong> {rental.rentalId}</p>
// //             <p><strong>Brand:</strong> {rental.brand}</p>
// //             <p><strong>Location:</strong> {rental.location}</p>
// //             <p><strong>Quantity:</strong> {rental.quantity}</p>
// //             <p><strong>Price/Hour:</strong> ${rental.pricePerHour}</p>
// //             <p><strong>Price/Day:</strong> ${rental.pricePerDay}</p>
// //             <p><strong>Description:</strong> {rental.description}</p>
// //             <p><strong>Status:</strong> {rental.status}</p>
// //             <p><strong>Seller ID:</strong> {rental.sellerId}</p>
// //             <p><strong>Seller Email:</strong> {rental.sellerInfo?.email || "N/A"}</p>
// //             <p><strong>Seller Phone:</strong> {rental.sellerInfo?.phoneNumber || "N/A"}</p>
// //
// //             {rental.status?.toLowerCase() === "pending" && (
// //               <div className="rental-actions">
// //                 <button onClick={() => handleApproval(rental.rentalId, "approved")}>
// //                   ✅ Approve
// //                 </button>
// //                 <button onClick={() => handleApproval(rental.rentalId, "rejected")}>
// //                   ❌ Reject
// //                 </button>
// //               </div>
// //             )}
// //           </div>
// //         ))}
// //       </div>
// //     </div>
// //   );
// // }
// //
// // export default Rentals;
// import React, { useState, useEffect } from "react";
// import "../styles/Rental.css";
//
// const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
//
// function Rentals() {
//   const [rentals, setRentals] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//
//   useEffect(() => {
//     const fetchRentals = async () => {
//       const query = `
//         query {
//           rentals {
//             rentalId
//             name
//             brand
//             location
//             pricePerHour
//             pricePerDay
//             description
//             quantity
//             image
//             status
//             sellerId
//             sellerInfo {
//               email
//               phoneNumber
//             }
//           }
//         }
//       `;
//       try {
//         const res = await fetch(GRAPHQL_URL, {
//           method: "POST",
//           headers: { "Content-Type": "application/json" },
//           body: JSON.stringify({ query }),
//         });
//         const result = await res.json();
//         if (result.errors) setError(result.errors[0].message);
//         else setRentals(result.data.rentals);
//       } catch (err) {
//         setError("Network error: " + err.message);
//       } finally {
//         setLoading(false);
//       }
//     };
//     fetchRentals();
//   }, []);
//
//   // ✅ Correct Update Function
//   const handleApproval = async (rentalId, status) => {
//     const mutation = `
//       mutation UpdateStatus($rentalId: String!, $status: String!) {
//         updateRentalStatus(rentalId: $rentalId, status: $status) {
//           rentalId
//           status
//         }
//       }
//     `;
//
//     try {
//       const res = await fetch(GRAPHQL_URL, {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify({
//           query: mutation,
//           variables: { rentalId, status },
//         }),
//       });
//
//       const result = await res.json();
//       if (!result.errors) {
//         setRentals((prev) =>
//           prev.map((r) =>
//             r.rentalId === rentalId ? { ...r, status } : r
//           )
//         );
//       }
//     } catch (err) {
//       console.error("Error updating rental:", err);
//     }
//   };
//
//   if (loading) return <p className="loading">Loading rentals...</p>;
//   if (error) return <p className="error">Error: {error}</p>;
//
//   return (
//     <div className="rentals-page">
//       <h2>🚁 Rentals Approval Dashboard</h2>
//       <div className="rentals-grid">
//         {rentals.map((rental) => (
//           <div key={rental.rentalId} className="rental-card">
//             <img src={rental.image} alt={rental.name} className="drone-image" />
//             <h3>{rental.name}</h3>
//             <p><strong>Status:</strong> {rental.status}</p>
//
//             {rental.status === "pending" && (
//               <div className="rental-actions">
//                 <button onClick={() => handleApproval(rental.rentalId, "approved")}>
//                   ✅ Approve
//                 </button>
//                 <button onClick={() => handleApproval(rental.rentalId, "rejected")}>
//                   ❌ Reject
//                 </button>
//               </div>
//             )}
//           </div>
//         ))}
//       </div>
//     </div>
//   );
// }
//
// export default Rentals;
//

import React, { useState, useEffect } from "react";
import "../styles/Rental.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function Rentals() {
  const [rentals, setRentals] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [selectedStatus, setSelectedStatus] = useState("pending");

  // ===== Fetch Rentals =====
  useEffect(() => {
    const fetchRentals = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          rentals {
            rentalId
            name
            brand
            location
            pricePerHour
            pricePerDay
            description
            quantity
            image
            status
            sellerId
            sellerInfo {
              email
              phoneNumber
            }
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
        else setRentals(result.data.rentals);
      } catch (err) {
        setError("Network error: " + err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchRentals();
  }, []);

  // ===== Update Status =====
  const handleApproval = async (rentalId, newStatus) => {
    const mutation = `
      mutation UpdateRentalStatus($rentalId: String!, $status: String!) {
        updateRentalStatus(rentalId: $rentalId, status: $status) {
          rentalId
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
          variables: { rentalId, status: newStatus },
        }),
      });

      const result = await res.json();
      if (result.errors) {
        alert(`Error updating rental: ${result.errors[0].message}`);
        return;
      }

      const updated = result.data.updateRentalStatus;
      setRentals((prev) =>
        prev.map((r) =>
          r.rentalId === updated.rentalId ? { ...r, status: updated.status } : r
        )
      );

      alert(`Rental ${newStatus} successfully!`);
    } catch (err) {
      alert(`Network error: ${err.message}`);
    }
  };

  if (loading) return <p className="rentals-loading">Loading rentals...</p>;
  if (error) return <p className="rentals-error">Error: {error}</p>;

  const filteredRentals = rentals.filter(
    (r) => r.status.toLowerCase() === selectedStatus
  );

  return (
    <div className="rentals-container">
      <h2 className="rentals-title">🚁 Rentals Approval Dashboard</h2>

      {/* ===== Tabs ===== */}
      <div className="rentals-status-tabs">
        {["pending", "approved", "rejected"].map((status) => (
          <button
            key={status}
            className={`rentals-tab ${
              selectedStatus === status ? "active" : ""
            }`}
            onClick={() => setSelectedStatus(status)}
          >
            {status === "pending" && "⏳ Pending"}
            {status === "approved" && "✅ Approved"}
            {status === "rejected" && "❌ Rejected"}
          </button>
        ))}
      </div>

      {/* ===== Cards ===== */}
      <div className="rentals-grid">
        {filteredRentals.length === 0 ? (
          <p className="rentals-empty-text">
            No {selectedStatus} rentals available.
          </p>
        ) : (
          filteredRentals.map((rental) => (
            <div key={rental.rentalId} className="rental-card">
              <div className={`rental-badge ${rental.status.toLowerCase()}`}>
                {rental.status}
              </div>

              <div className="rental-image-wrapper">
                {rental.image ? (
                  <img
                    src={rental.image}
                    alt={rental.name}
                    className="rental-image"
                  />
                ) : (
                  <div className="rental-no-image">No Image</div>
                )}
              </div>

              <div className="rental-details">
                <h3>{rental.name}</h3>
                <p><strong>ID:</strong> {rental.rentalId}</p>
                <p><strong>Brand:</strong> {rental.brand}</p>
                <p><strong>Location:</strong> {rental.location}</p>
                <p><strong>Quantity:</strong> {rental.quantity}</p>
                <p><strong>Price/Hour:</strong> ₹{rental.pricePerHour}</p>
                <p><strong>Price/Day:</strong> ₹{rental.pricePerDay}</p>
                <p><strong>Description:</strong> {rental.description}</p>

                {rental.sellerInfo ? (
                  <>
                    <p><strong>Seller ID:</strong> {rental.sellerId}</p>
                    <p><strong>Phone:</strong> {rental.sellerInfo.phoneNumber}</p>
                    <p><strong>Email:</strong> {rental.sellerInfo.email}</p>
                  </>
                ) : (
                  <p><strong>Seller:</strong> Not available</p>
                )}

                {rental.status.toLowerCase() === "pending" && (
                  <div className="rental-actions">
                    <button
                      onClick={() =>
                        handleApproval(rental.rentalId, "approved")
                      }
                      className="rental-approve-btn"
                    >
                      ✅ Approve
                    </button>
                    <button
                      onClick={() =>
                        handleApproval(rental.rentalId, "rejected")
                      }
                      className="rental-reject-btn"
                    >
                      ❌ Reject
                    </button>
                  </div>
                )}
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}

export default Rentals;
