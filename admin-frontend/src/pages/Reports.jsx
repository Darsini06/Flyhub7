// // import React, { useState, useEffect } from "react";
// //
// // const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
// //
// // export default function PendingDrones() {
// //   const [drones, setDrones] = useState([]);
// //   const [loading, setLoading] = useState(true);
// //   const [error, setError] = useState(null);
// //
// //   useEffect(() => {
// //     const fetchDrones = async () => {
// //       setLoading(true);
// //       try {
// //         const query = `
// //           query {
// //             drones {
// //               droneId
// //               name
// //               brand
// //               uin
// //               price
// //               description
// //               image
// //               status
// //               sellerInfo { email phoneNumber }
// //             }
// //           }
// //         `;
// //         const res = await fetch(GRAPHQL_URL, {
// //           method: "POST",
// //           headers: { "Content-Type": "application/json" },
// //           body: JSON.stringify({ query }),
// //         });
// //
// //         const result = await res.json();
// //
// //         if (result.errors) {
// //           setError(result.errors[0].message);
// //         } else {
// //           const dronesData = result.data?.drones || []; // ✅ Prevents null
// //           const pending = dronesData.filter(
// //             (d) => d.status?.toLowerCase() === "pending"
// //           );
// //           setDrones(pending);
// //         }
// //       } catch (err) {
// //         setError(err.message);
// //       } finally {
// //         setLoading(false);
// //       }
// //     };
// //     fetchDrones();
// //   }, []);
// //
// //   // ✅ Approve/Reject drone
// //   const handleStatus = async (uin, status) => {
// //     const mutation = `
// //       mutation {
// //         updateDroneStatus(uin: "${uin}", status: "${status}") {
// //           uin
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
// //       if (result.errors) {
// //         alert(result.errors[0].message);
// //       } else {
// //         // ✅ Remove updated drone from pending list
// //         setDrones((prev) => prev.filter((d) => d.uin !== uin));
// //       }
// //     } catch (err) {
// //       alert("Failed to update drone status: " + err.message);
// //     }
// //   };
// //
// //   // ✅ Delete drone
// //   const handleDelete = async (uin) => {
// //     if (!window.confirm("Delete this drone?")) return;
// //
// //     const mutation = `
// //       mutation {
// //         deleteDrone(uin: "${uin}") {
// //           uin
// //         }
// //       }
// //     `;
// //     try {
// //       const res = await fetch(GRAPHQL_URL, {
// //         method: "POST",
// //         headers: { "Content-Type": "application/json" },
// //         body: JSON.stringify({ query: mutation }),
// //       });
// //
// //       const result = await res.json();
// //       if (result.errors) {
// //         alert(result.errors[0].message);
// //       } else {
// //         setDrones((prev) => prev.filter((d) => d.uin !== uin));
// //       }
// //     } catch (err) {
// //       alert("Failed to delete drone: " + err.message);
// //     }
// //   };
// //
// //   if (loading) return <p>Loading...</p>;
// //   if (error) return <p style={{ color: "red" }}>{error}</p>;
// //
// //   return (
// //     <div style={{ padding: "20px" }}>
// //       <h2>Pending Drones</h2>
// //       {drones.length === 0 ? (
// //         <p>No pending drones</p>
// //       ) : (
// //         drones.map((drone) => (
// //           <div
// //             key={drone.uin}
// //             style={{
// //               border: "1px solid #ccc",
// //               padding: "10px",
// //               margin: "10px 0",
// //               borderRadius: "10px",
// //             }}
// //           >
// //             <h3>{drone.name}</h3>
// //             <p><strong>UIN:</strong> {drone.uin}</p>
// //             <p><strong>Brand:</strong> {drone.brand}</p>
// //             <p><strong>Price:</strong> ₹{drone.price}</p>
// //             <p><strong>Status:</strong> {drone.status}</p>
// //             <p><strong>Seller Email:</strong> {drone.sellerInfo?.email}</p>
// //             <p><strong>Seller Phone:</strong> {drone.sellerInfo?.phoneNumber}</p>
// //
// //             <button onClick={() => handleStatus(drone.uin, "approved")} style={{ marginRight: "10px" }}>
// //               ✅ Approve
// //             </button>
// //             <button onClick={() => handleStatus(drone.uin, "rejected")} style={{ marginRight: "10px" }}>
// //               ❌ Reject
// //             </button>
// //             <button onClick={() => handleDelete(drone.uin)}>🗑 Delete</button>
// //           </div>
// //         ))
// //       )}
// //     </div>
// //   );
// // }
//
// import React, { useState, useEffect } from "react";
//
// const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
//
// export default function PendingDrones() {
//   const [drones, setDrones] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//
//   // 🟢 Fetch pending drones
//   useEffect(() => {
//     const fetchDrones = async () => {
//       setLoading(true);
//       try {
//         const query = `
//           query {
//             drones {
//               droneId
//               name
//               brand
//               uin
//               price
//               description
//               image
//               status
//               sellerInfo { email phoneNumber }
//             }
//           }
//         `;
//
//         const res = await fetch(GRAPHQL_URL, {
//           method: "POST",
//           headers: { "Content-Type": "application/json" },
//           body: JSON.stringify({ query }),
//         });
//
//         const result = await res.json();
//
//         if (result.errors) {
//           setError(result.errors[0].message);
//         } else {
//           const dronesData = result.data?.drones || [];
//           const pending = dronesData.filter(
//             (d) => d.status?.toLowerCase() === "pending"
//           );
//           setDrones(pending);
//         }
//       } catch (err) {
//         setError("Network Error: " + err.message);
//       } finally {
//         setLoading(false);
//       }
//     };
//
//     fetchDrones();
//   }, []);
//
//   // 🟢 Approve or Reject drone
//   const handleStatus = async (uin, status) => {
//     const mutation = `
//       mutation {
//         updateDroneStatus(uin: "${uin}", status: "${status}") {
//           uin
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
//       if (result.errors) {
//         alert(result.errors[0].message);
//         return;
//       }
//
//       // ✅ If approved, add it to market drones
//       if (status === "approved") {
//         const addToMarket = `
//           mutation {
//             addDroneToMarket(uin: "${uin}") {
//               uin
//               name
//               brand
//               price
//               description
//               image
//               status
//             }
//           }
//         `;
//         await fetch(GRAPHQL_URL, {
//           method: "POST",
//           headers: { "Content-Type": "application/json" },
//           body: JSON.stringify({ query: addToMarket }),
//         });
//       }
//
//       // ✅ Remove from pending list (UI update)
//       setDrones((prev) => prev.filter((d) => d.uin !== uin));
//     } catch (err) {
//       alert("Failed to update status: " + err.message);
//     }
//   };
//
//   // 🟢 Delete drone permanently
//   const handleDelete = async (uin) => {
//     if (!window.confirm("Are you sure you want to delete this drone?")) return;
//
//     const mutation = `
//       mutation {
//         deleteDrone(uin: "${uin}") {
//           uin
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
//
//       if (result.errors) {
//         alert(result.errors[0].message);
//       } else {
//         setDrones((prev) => prev.filter((d) => d.uin !== uin));
//       }
//     } catch (err) {
//       alert("Failed to delete drone: " + err.message);
//     }
//   };
//
//   // 🟢 Render
//   if (loading) return <p>Loading pending drones...</p>;
//   if (error) return <p style={{ color: "red" }}>{error}</p>;
//
//   return (
//     <div style={{ padding: "20px" }}>
//       <h2>🚁 Pending Drones Dashboard</h2>
//
//       {drones.length === 0 ? (
//         <p>No pending drones found.</p>
//       ) : (
//         drones.map((drone) => (
//           <div
//             key={drone.uin}
//             style={{
//               border: "1px solid #ccc",
//               borderRadius: "10px",
//               padding: "15px",
//               margin: "10px 0",
//               backgroundColor: "#f9f9f9",
//             }}
//           >
//             <h3>{drone.name}</h3>
//             <p><strong>UIN:</strong> {drone.uin}</p>
//             <p><strong>Brand:</strong> {drone.brand}</p>
//             <p><strong>Price:</strong> ₹{drone.price}</p>
//             <p><strong>Description:</strong> {drone.description}</p>
//             <p><strong>Status:</strong> {drone.status}</p>
//             <p><strong>Seller Email:</strong> {drone.sellerInfo?.email}</p>
//             <p><strong>Seller Phone:</strong> {drone.sellerInfo?.phoneNumber}</p>
//
//             <button
//               onClick={() => handleStatus(drone.uin, "approved")}
//               style={{ marginRight: "10px", backgroundColor: "#4CAF50", color: "white", padding: "5px 10px" }}
//             >
//               ✅ Approve
//             </button>
//             <button
//               onClick={() => handleStatus(drone.uin, "rejected")}
//               style={{ marginRight: "10px", backgroundColor: "#f44336", color: "white", padding: "5px 10px" }}
//             >
//               ❌ Reject
//             </button>
//             <button
//               onClick={() => handleDelete(drone.uin)}
//               style={{ backgroundColor: "#555", color: "white", padding: "5px 10px" }}
//             >
//               🗑 Delete
//             </button>
//           </div>
//         ))
//       )}
//     </div>
//   );
// }
//
import React, { useState, useEffect } from "react";
import "../styles/Accessories.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function Drones() {
  const [drones, setDrones] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchDrones = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          drones {
            uin
            name
            brand
            price
            description
            image
            status
            sellerInfo { email phoneNumber }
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
        else {
          setDrones(result.data.drones.filter(d => d.status.toLowerCase() === "pending"));
        }
      } catch (err) {
        setError("Network error: " + err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchDrones();
  }, []);

  const handleApproval = async (uin, status) => {
    const mutation = `
      mutation {
        updateDroneStatus(uin: "${uin}", status: "${status}") {
          uin
          status
        }
      }
    `;

    try {
      await fetch(GRAPHQL_URL, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ query: mutation }),
      });

      // Remove from pending list
      setDrones(prev => prev.filter(d => d.uin !== uin));
    } catch (err) {
      console.error("Error updating drone:", err);
    }
  };

  if (loading) return <p>Loading drones...</p>;
  if (error) return <p style={{ color: "red" }}>{error}</p>;

  return (
    <div className="accessories">
      <h2>🚁 Drones Approval Dashboard</h2>
      <div className="accessories-cards">
        {drones.length === 0 && <p>No drones to approve.</p>}
        {drones.map(drone => (
          <div key={drone.uin} className="accessories-card">
            <img src={drone.image} alt={drone.name} className="drone-image" />
            <h3>{drone.name}</h3>
            <p><strong>Brand:</strong> {drone.brand}</p>
            <p><strong>Price:</strong> ₹{drone.price}</p>
            <p><strong>Description:</strong> {drone.description}</p>
            <p><strong>Status:</strong> {drone.status}</p>
            {drone.sellerInfo ? (
              <>
                <p><strong>Email:</strong> {drone.sellerInfo.email}</p>
                <p><strong>Phone:</strong> {drone.sellerInfo.phoneNumber}</p>
              </>
            ) : <p><strong>Seller:</strong> Not available</p>}
            {drone.status.toLowerCase() === "pending" && (
              <div className="actions">
                <button onClick={() => handleApproval(drone.uin, "approved")}>✅ Approve</button>
                <button onClick={() => handleApproval(drone.uin, "rejected")}>❌ Reject</button>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default Drones;

