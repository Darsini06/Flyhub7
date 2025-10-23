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
//       setLoading(true);
//       setError(null);
//
//       const query = `
//         query {
//           rentals {
//
//             rentalId       # Added rentalId
//             name
//             brand
//             location
//             pricePerHour
//             pricePerDay
//             description
//             quantity       # Added quantity
//             image
//             status
//           }
//         }
//       `;
//
//       try {
//         const res = await fetch(GRAPHQL_URL, {
//           method: "POST",
//           headers: { "Content-Type": "application/json" },
//           body: JSON.stringify({ query }),
//         });
//
//         const result = await res.json();
//         if (result.errors) setError(result.errors[0].message);
//         else setRentals(result.data.rentals);
//       } catch (err) {
//         setError("Network error: " + err.message);
//       } finally {
//         setLoading(false);
//       }
//     };
//
//     fetchRentals();
//   }, []);
//
//   const handleApproval = async (id, status) => {
//     const mutation = `
//       mutation {
//         updateRentalStatus(id: "${id}", status: "${status}") {
//           id
//           status
//         }
//       }
//     `;
//
//     try {
//       const res = await fetch(GRAPHQL_URL, {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify({ query: mutation }),
//       });
//
//       const result = await res.json();
//       if (result.errors) console.error(result.errors);
//       else {
//         setRentals((prev) =>
//           prev
//             .map((r) => (r.id === id ? { ...r, status } : r))
//             .filter((r) => r.status !== "rejected")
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
//         {rentals.length === 0 && <p>No rentals to approve.</p>}
//         {rentals.map((rental) => (
//           <div key={rental.id} className="rental-card">
//             <img src={rental.image} alt={rental.name} className="drone-image" />
//             <h3>{rental.name}</h3>
//             <p><strong>Rental ID:</strong> {rental.rentalId}</p>
//             <p><strong>Brand:</strong> {rental.brand}</p>
//             <p><strong>Location:</strong> {rental.location}</p>
//             <p><strong>Quantity:</strong> {rental.quantity}</p>   {/* Display quantity */}
//             <p><strong>Price/Hour:</strong> ${rental.pricePerHour}</p>
//             <p><strong>Price/Day:</strong> ${rental.pricePerDay}</p>
//             <p><strong>Description:</strong> {rental.description}</p>
//             <p><strong>Status:</strong> {rental.status}</p>
//
//             {rental.status?.toLowerCase() === "pending" && (
//               <div className="rental-actions">
//                 <button onClick={() => handleApproval(rental.id, "approved")}>
//                   ✅ Approve
//                 </button>
//                 <button onClick={() => handleApproval(rental.id, "rejected")}>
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

import React, { useState, useEffect } from "react";
import "../styles/Rental.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function Rentals() {
  const [rentals, setRentals] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch rentals from backend
  useEffect(() => {
    const fetchRentals = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          rentals {
            rentalId
            uin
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

  // Approve / Reject handler
  const handleApproval = async (uin, status) => {
    const mutation = `
      mutation {
        updateRentalStatus(uin: "${uin}", status: "${status}") {
          uin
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
        setRentals((prev) =>
          prev.map((r) => (r.uin === uin ? { ...r, status } : r))
        );
      }
    } catch (err) {
      console.error("Error updating rental:", err);
    }
  };

  if (loading) return <p className="loading">Loading rentals...</p>;
  if (error) return <p className="error">Error: {error}</p>;

  return (
    <div className="rentals-page">
      <h2>🚁 Rentals Approval Dashboard</h2>
      <div className="rentals-grid">
        {rentals.length === 0 && <p>No rentals to approve.</p>}
        {rentals.map((rental) => (
          <div key={rental.uin} className="rental-card">
            <img src={rental.image} alt={rental.name} className="drone-image" />
            <h3>{rental.name}</h3>
            <p><strong>Rental ID:</strong> {rental.rentalId}</p>
            <p><strong>UIN:</strong> {rental.uin}</p>
            <p><strong>Brand:</strong> {rental.brand}</p>
            <p><strong>Location:</strong> {rental.location}</p>
            <p><strong>Quantity:</strong> {rental.quantity}</p>
            <p><strong>Price/Hour:</strong> ${rental.pricePerHour}</p>
            <p><strong>Price/Day:</strong> ${rental.pricePerDay}</p>
            <p><strong>Description:</strong> {rental.description}</p>
            <p><strong>Status:</strong> {rental.status}</p>
            <p><strong>Seller ID:</strong> {rental.sellerId}</p>
            <p><strong>Seller Email:</strong> {rental.sellerInfo?.email || "N/A"}</p>
            <p><strong>Seller Phone:</strong> {rental.sellerInfo?.phoneNumber || "N/A"}</p>

            {rental.status?.toLowerCase() === "pending" && (
              <div className="rental-actions">
                <button onClick={() => handleApproval(rental.uin, "approved")}>
                  ✅ Approve
                </button>
                <button onClick={() => handleApproval(rental.uin, "rejected")}>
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

export default Rentals;
