// // // // // import React, { useState, useEffect } from "react";
// // // // // import "../styles/Page.css";
// // // // //
// // // // // const GRAPHQL_URL = "http://127.0.0.1:5001/graphql"; // Your GraphQL endpoint
// // // // //
// // // // // function Users() {
// // // // //   const [drones, setDrones] = useState([]);
// // // // //   const [loading, setLoading] = useState(true);
// // // // //   const [error, setError] = useState(null);
// // // // //
// // // // //   // Fetch drones from backend GraphQL API
// // // // //   useEffect(() => {
// // // // //     const fetchDrones = async () => {
// // // // //       setLoading(true);
// // // // //       setError(null);
// // // // //
// // // // //       const query = `
// // // // //         query {
// // // // //           drones {
// // // // //
// // // // //             droneId
// // // // //             name
// // // // //             brand
// // // // //             uin
// // // // //             price
// // // // //             description
// // // // //             image
// // // // //             status
// // // // //           }
// // // // //         }
// // // // //       `;
// // // // //
// // // // //       try {
// // // // //         const response = await fetch(GRAPHQL_URL, {
// // // // //           method: "POST",
// // // // //           headers: { "Content-Type": "application/json" },
// // // // //           body: JSON.stringify({ query }),
// // // // //         });
// // // // //
// // // // //         const result = await response.json();
// // // // //
// // // // //         if (result.errors) {
// // // // //           setError(result.errors[0].message);
// // // // //         } else {
// // // // //           const rejectedDrones =
// // // // //             JSON.parse(localStorage.getItem("rejectedDrones")) || [];
// // // // //           const filteredDrones = result.data.drones.filter(
// // // // //             (drone) => !rejectedDrones.some((d) => d.id === drone.id)
// // // // //           );
// // // // //           setDrones(filteredDrones);
// // // // //         }
// // // // //       } catch (err) {
// // // // //         setError("Network error: " + err.message);
// // // // //       } finally {
// // // // //         setLoading(false);
// // // // //       }
// // // // //     };
// // // // //
// // // // //     fetchDrones();
// // // // //   }, []);
// // // // //
// // // // //   // Approve or reject drone
// // // // //   const handleApproval = async (id, status) => {
// // // // //     const mutation = `
// // // // //       mutation {
// // // // //         updateDroneStatus(id: "${id}", status: "${status}") {
// // // // //           id
// // // // //           status
// // // // //         }
// // // // //       }
// // // // //     `;
// // // // //
// // // // //     try {
// // // // //       const response = await fetch(GRAPHQL_URL, {
// // // // //         method: "POST",
// // // // //         headers: { "Content-Type": "application/json" },
// // // // //         body: JSON.stringify({ query: mutation }),
// // // // //       });
// // // // //
// // // // //       const result = await response.json();
// // // // //
// // // // //       if (!result.errors) {
// // // // //         const updatedDrone = result.data.updateDroneStatus;
// // // // //
// // // // //         setDrones((prev) =>
// // // // //           prev
// // // // //             .map((drone) =>
// // // // //               drone.id === id ? { ...drone, status: updatedDrone.status } : drone
// // // // //             )
// // // // //             .filter((drone) => drone.status !== "rejected")
// // // // //         );
// // // // //
// // // // //         if (status === "rejected") {
// // // // //           const storedRejected =
// // // // //             JSON.parse(localStorage.getItem("rejectedDrones")) || [];
// // // // //           if (!storedRejected.find((d) => d.id === updatedDrone.id)) {
// // // // //             storedRejected.push(updatedDrone);
// // // // //             localStorage.setItem(
// // // // //               "rejectedDrones",
// // // // //               JSON.stringify(storedRejected)
// // // // //             );
// // // // //           }
// // // // //         }
// // // // //       }
// // // // //     } catch (err) {
// // // // //       console.error("Error updating drone status:", err);
// // // // //     }
// // // // //   };
// // // // //
// // // // //   if (loading) return <p>Loading drones...</p>;
// // // // //   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
// // // // //
// // // // //   return (
// // // // //     <div className="page">
// // // // //       <h2>🛸 Drone Approval Dashboard</h2>
// // // // //       <div className="drone-cards">
// // // // //         {drones.length === 0 && <p>No drones to approve.</p>}
// // // // //         {drones.map((drone) => (
// // // // //           <div key={drone.id} className="drone-card">
// // // // //             <img
// // // // //               src={drone.image}
// // // // //               alt={drone.name}
// // // // //               className="drone-image"
// // // // //             />
// // // // //             <h3>{drone.name}</h3>
// // // // //
// // // // //             {/* ✅ Added Drone ID and Quantity */}
// // // // //             <p><strong>Drone ID:</strong> {drone.droneId}</p>
// // // // //
// // // // //
// // // // //             <p><strong>Brand:</strong> {drone.brand}</p>
// // // // //             <p><strong>UIN Number:</strong> {drone.uin}</p>
// // // // //             <p><strong>Price:</strong> ${drone.price}</p>
// // // // //             <p><strong>Description:</strong> {drone.description}</p>
// // // // //             <p><strong>Status:</strong> {drone.status}</p>
// // // // //
// // // // //             {drone.status.toLowerCase() === "pending" && (
// // // // //               <div className="actions">
// // // // //                 <button onClick={() => handleApproval(drone.id, "approved")}>
// // // // //                   ✅ Approve
// // // // //                 </button>
// // // // //                 <button onClick={() => handleApproval(drone.id, "rejected")}>
// // // // //                   ❌ Reject
// // // // //                 </button>
// // // // //               </div>
// // // // //             )}
// // // // //           </div>
// // // // //         ))}
// // // // //       </div>
// // // // //     </div>
// // // // //   );
// // // // // }
// // // // //
// // // // // export default Users;
// // // //
// // // // import React, { useState, useEffect } from "react";
// // // // import { useNavigate } from "react-router-dom";
// // // // import "../styles/Page.css";
// // // //
// // // // const GRAPHQL_URL = "http://127.0.0.1:5001/graphql";
// // // //
// // // // function PendingDrones() {
// // // //   const [drones, setDrones] = useState([]);
// // // //   const [loading, setLoading] = useState(true);
// // // //   const [error, setError] = useState(null);
// // // //   const navigate = useNavigate();
// // // //
// // // //   useEffect(() => {
// // // //     const fetchDrones = async () => {
// // // //       setLoading(true);
// // // //       setError(null);
// // // //       const query = `
// // // //         query {
// // // //           drones {
// // // //             id
// // // //             droneId
// // // //             name
// // // //             brand
// // // //             uin
// // // //             price
// // // //             description
// // // //             image
// // // //             status
// // // //             sellerId
// // // //           }
// // // //         }
// // // //       `;
// // // //
// // // //       try {
// // // //         const response = await fetch(GRAPHQL_URL, {
// // // //           method: "POST",
// // // //           headers: { "Content-Type": "application/json" },
// // // //           body: JSON.stringify({ query }),
// // // //         });
// // // //         const result = await response.json();
// // // //
// // // //         if (result.errors) {
// // // //           setError(result.errors[0].message);
// // // //         } else {
// // // //           const pending = result.data.drones.filter(d => d.status === "pending");
// // // //           setDrones(pending);
// // // //         }
// // // //       } catch (err) {
// // // //         setError("Network error: " + err.message);
// // // //       } finally {
// // // //         setLoading(false);
// // // //       }
// // // //     };
// // // //
// // // //     fetchDrones();
// // // //   }, []);
// // // //
// // // //   const handleApproval = async (id, status) => {
// // // //     const mutation = `
// // // //       mutation {
// // // //         updateDroneStatus(id: "${id}", status: "${status}") {
// // // //           id
// // // //           status
// // // //         }
// // // //       }
// // // //     `;
// // // //
// // // //     try {
// // // //       const response = await fetch(GRAPHQL_URL, {
// // // //         method: "POST",
// // // //         headers: { "Content-Type": "application/json" },
// // // //         body: JSON.stringify({ query: mutation }),
// // // //       });
// // // //
// // // //       const result = await response.json();
// // // //       if (!result.errors) {
// // // //         setDrones(prev => prev.filter(d => d.id !== id));
// // // //
// // // //         if (status === "approved") navigate("/approved-drones");
// // // //         else if (status === "rejected") navigate("/rejected-drones");
// // // //       }
// // // //     } catch (err) {
// // // //       console.error("Error updating drone status:", err);
// // // //       alert("Failed to update drone status.");
// // // //     }
// // // //   };
// // // //
// // // //   if (loading) return <p>Loading drones...</p>;
// // // //   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
// // // //
// // // //   return (
// // // //     <div className="page">
// // // //       <h2>🛸 Pending Drone Approvals</h2>
// // // //       <div className="drone-cards">
// // // //         {drones.length === 0 && <p>No drones to approve.</p>}
// // // //         {drones.map(drone => (
// // // //           <div key={drone.id} className="drone-card">
// // // //             {drone.image && <img src={drone.image} alt={drone.name} className="drone-image" />}
// // // //             <h3>{drone.name}</h3>
// // // //             <p><strong>Drone ID:</strong> {drone.droneId}</p>
// // // //             <p><strong>Seller ID:</strong> {drone.sellerId}</p>
// // // //             <p><strong>Brand:</strong> {drone.brand}</p>
// // // //             <p><strong>UIN:</strong> {drone.uin}</p>
// // // //             <p><strong>Price:</strong> ${drone.price}</p>
// // // //             <p><strong>Description:</strong> {drone.description}</p>
// // // //             <p><strong>Status:</strong> {drone.status}</p>
// // // //             <div className="actions">
// // // //               <button onClick={() => handleApproval(drone.id, "approved")}>✅ Approve</button>
// // // //               <button onClick={() => handleApproval(drone.id, "rejected")}>❌ Reject</button>
// // // //             </div>
// // // //           </div>
// // // //         ))}
// // // //       </div>
// // // //     </div>
// // // //   );
// // // // }
// // // //
// // // // export default PendingDrones;
// // // //
// // // //
// // //
// // // import React, { useState, useEffect } from "react";
// // // import { useNavigate } from "react-router-dom";
// // // import "../styles/Page.css";
// // //
// // // const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
// // //
// // // function PendingDrones() {
// // //   const [drones, setDrones] = useState([]);
// // //   const [loading, setLoading] = useState(true);
// // //   const [error, setError] = useState(null);
// // //   const navigate = useNavigate();
// // //
// // //   useEffect(() => {
// // //     const fetchDrones = async () => {
// // //       setLoading(true);
// // //       setError(null);
// // //       const query = `
// // //         query {
// // //           drones {
// // //             droneId
// // //             name
// // //             brand
// // //             uin
// // //             price
// // //             description
// // //             image
// // //             status
// // //             sellerId
// // //           }
// // //         }
// // //       `;
// // //
// // //       try {
// // //         const response = await fetch(GRAPHQL_URL, {
// // //           method: "POST",
// // //           headers: { "Content-Type": "application/json" },
// // //           body: JSON.stringify({ query }),
// // //         });
// // //         const result = await response.json();
// // //
// // //         if (result.errors) {
// // //           setError(result.errors[0].message);
// // //         } else {
// // //           const pending = result.data.drones.filter(d => d.status === "pending");
// // //           setDrones(pending);
// // //         }
// // //       } catch (err) {
// // //         setError("Network error: " + err.message);
// // //       } finally {
// // //         setLoading(false);
// // //       }
// // //     };
// // //
// // //     fetchDrones();
// // //   }, []);
// // //
// // //   const handleApproval = async (id, status) => {
// // //     const mutation = `
// // //       mutation {
// // //         updateDroneStatus(id: "${id}", status: "${status}") {
// // //           id
// // //           status
// // //         }
// // //       }
// // //     `;
// // //
// // //     try {
// // //       const response = await fetch(GRAPHQL_URL, {
// // //         method: "POST",
// // //         headers: { "Content-Type": "application/json" },
// // //         body: JSON.stringify({ query: mutation }),
// // //       });
// // //
// // //       const result = await response.json();
// // //       if (!result.errors) {
// // //         setDrones(prev => prev.filter(d => d.id !== id));
// // //
// // //         if (status === "approved") navigate("/approved-drones");
// // //         else if (status === "rejected") navigate("/rejected-drones");
// // //       }
// // //     } catch (err) {
// // //       console.error("Error updating drone status:", err);
// // //       alert("Failed to update drone status.");
// // //     }
// // //   };
// // //
// // //   if (loading) return <p>Loading drones...</p>;
// // //   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
// // //
// // //   return (
// // //     <div className="page">
// // //       <h2>🛸 Pending Drone Approvals</h2>
// // //       <div className="drone-cards">
// // //         {drones.length === 0 && <p>No drones to approve.</p>}
// // //         {drones.map(drone => (
// // //           <div key={drone.id} className="drone-card">
// // //             {drone.image && <img src={drone.image} alt={drone.name} className="drone-image" />}
// // //             <h3>{drone.name}</h3>
// // //             <p><strong>Drone ID:</strong> {drone.droneId}</p>
// // //             <p><strong>Seller ID:</strong> {drone.sellerId}</p>
// // //             <p><strong>Brand:</strong> {drone.brand}</p>
// // //             <p><strong>UIN:</strong> {drone.uin}</p>
// // //             <p><strong>Price:</strong> ${drone.price}</p>
// // //             <p><strong>Description:</strong> {drone.description}</p>
// // //             <p><strong>Status:</strong> {drone.status}</p>
// // //             <div className="actions">
// // //               <button onClick={() => handleApproval(drone.id, "approved")}>✅ Approve</button>
// // //               <button onClick={() => handleApproval(drone.id, "rejected")}>❌ Reject</button>
// // //             </div>
// // //           </div>
// // //         ))}
// // //       </div>
// // //     </div>
// // //   );
// // // }
// // //
// // // export default PendingDrones;
// // //
// //
// // import React, { useState, useEffect } from "react";
// // import { useNavigate } from "react-router-dom";
// // import "../styles/Page.css";
// //
// // const GRAPHQL_URL = "http://192.168.0.183:5001/graphql"; // Your backend URL
// //
// // function PendingDrones() {
// //   const [drones, setDrones] = useState([]);
// //   const [loading, setLoading] = useState(true);
// //   const [error, setError] = useState(null);
// //   const navigate = useNavigate();
// //
// //   // ✅ Fetch drones on page load
// //   useEffect(() => {
// //     const fetchDrones = async () => {
// //       setLoading(true);
// //       setError(null);
// //
// //       const query = `
// //         query {
// //           drones {
// //             droneId
// //             name
// //             brand
// //             uin
// //             price
// //             description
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
// //         const response = await fetch(GRAPHQL_URL, {
// //           method: "POST",
// //           headers: { "Content-Type": "application/json" },
// //           body: JSON.stringify({ query }),
// //         });
// //
// //         const result = await response.json();
// //
// //         if (result.errors) {
// //           setError(result.errors[0].message);
// //         } else {
// //           // ✅ Filter only pending drones
// //           const pending = result.data.drones.filter(
// //             (d) => d.status && d.status.toLowerCase() === "pending"
// //           );
// //           setDrones(pending);
// //         }
// //       } catch (err) {
// //         setError("Network error: " + err.message);
// //       } finally {
// //         setLoading(false);
// //       }
// //     };
// //
// //     fetchDrones();
// //   }, []);
// //
// //   const handleApproval = async (id, status) => {
// //     const mutation = `
// //       mutation {
// //         updateDroneStatus(id: "${id}", status: "${status}") {
// //           droneId
// //           status
// //         }
// //       }
// //     `;
// //
// //
// //     try {
// //       const response = await fetch(GRAPHQL_URL, {
// //         method: "POST",
// //         headers: { "Content-Type": "application/json" },
// //         body: JSON.stringify({ query: mutation }),
// //       });
// //
// //       const result = await response.json();
// //
// //       if (!result.errors) {
// //         setDrones(prev => prev.filter(d => d.droneId !== id));
// //         if (status === "approved") navigate("/approved-drones");
// //         else navigate("/rejected-drones");
// //       } else {
// //         alert("Error: " + result.errors[0].message);
// //       }
// //     } catch (err) {
// //       console.error(err);
// //       alert("Failed to update status.");
// //     }
// //   };
// //
// //
// //   if (loading) return <p>Loading drones...</p>;
// //   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
// //
// //   return (
// //     <div className="page">
// //       <h2>🛸 Pending Drone Approvals</h2>
// //       <div className="drone-cards">
// //         {drones.length === 0 && <p>No drones to approve.</p>}
// //
// //         {drones.map((drone) => (
// //           <div key={drone.droneId} className="drone-card">
// //             {drone.image && (
// //               <img
// //                 src={drone.image}
// //                 alt={drone.name}
// //                 className="drone-image"
// //               />
// //             )}
// //             <h3>{drone.name}</h3>
// //             <p><strong>Drone ID:</strong> {drone.droneId}</p>
// //             <p><strong>Seller ID:</strong> {drone.sellerId}</p>
// //             <p><strong>Seller Email:</strong> {drone.sellerInfo?.email}</p>
// //             <p><strong>Seller Phone:</strong> {drone.sellerInfo?.phoneNumber}</p>
// //             <p><strong>Brand:</strong> {drone.brand}</p>
// //             <p><strong>UIN:</strong> {drone.uin}</p>
// //             <p><strong>Price:</strong> ₹{drone.price}</p>
// //             <p><strong>Description:</strong> {drone.description}</p>
// //             <p><strong>Status:</strong> {drone.status}</p>
// //
// //             <div className="actions">
// //               <button
// //                 className="approve-btn"
// //                 onClick={() => handleApproval(drone.droneId, "approved")}
// //               >
// //                 ✅ Approve
// //               </button>
// //               <button
// //                 className="reject-btn"
// //                 onClick={() => handleApproval(drone.droneId, "rejected")}
// //               >
// //                 ❌ Reject
// //               </button>
// //             </div>
// //           </div>
// //         ))}
// //       </div>
// //     </div>
// //   );
// // }
// //
// // export default PendingDrones;
//
// import React, { useState, useEffect } from "react";
// import { useNavigate } from "react-router-dom";
// import "../styles/Page.css";
//
// const GRAPHQL_URL = "http://192.168.0.183:5001/graphql"; // ✅ Your backend URL
//
// function PendingDrones() {
//   const [drones, setDrones] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//   const navigate = useNavigate();
//
//   // ✅ Fetch pending drones
//   useEffect(() => {
//     const fetchDrones = async () => {
//       setLoading(true);
//       setError(null);
//
//       const query = `
//         query {
//           drones {
//             droneId
//             name
//             brand
//             uin
//             price
//             description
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
//
//       try {
//         const response = await fetch(GRAPHQL_URL, {
//           method: "POST",
//           headers: { "Content-Type": "application/json" },
//           body: JSON.stringify({ query }),
//         });
//
//         const result = await response.json();
//         if (result.errors) {
//           setError(result.errors[0].message);
//         } else {
//           const pending = result.data.drones.filter(
//             (d) => d.status && d.status.toLowerCase() === "pending"
//           );
//           setDrones(pending);
//         }
//       } catch (err) {
//         setError("Network error: " + err.message);
//       } finally {
//         setLoading(false);
//       }
//     };
//
//     fetchDrones();
//   }, []);
//
//   // ✅ Update drone status using droneId
//   const handleApproval = async (droneId, status) => {
//     console.log("🆔 Updating drone with droneId:", droneId, "to status:", status);
//
//     const mutation = `
//       mutation {
//         updateDroneStatus(droneId: "${droneId}", status: "${status}") {
//           droneId
//           status
//         }
//       }
//     `;
//
//     try {
//       const response = await fetch(GRAPHQL_URL, {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify({ query: mutation }),
//       });
//
//       const result = await response.json();
//       console.log("🔸 Mutation result:", result);
//
//       if (result.errors) {
//         alert("Error: " + result.errors[0].message);
//       } else {
//         // ✅ Remove drone from list after status update
//         setDrones((prev) => prev.filter((d) => d.droneId !== droneId));
//
//         // ✅ Navigate
//         if (status === "approved") {
//           navigate("/approval");
//         } else {
//           navigate("/rejected");
//         }
//       }
//     } catch (err) {
//       console.error("❌ Network error:", err);
//       alert("Network error: " + err.message);
//     }
//   };
//
//   if (loading) return <p>Loading drones...</p>;
//   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
//
//   return (
//     <div className="page">
//       <h2>🛸 Pending Drone Approvals</h2>
//       <div className="drone-cards">
//         {drones.length === 0 && <p>No pending drones.</p>}
//
//         {drones.map((drone) => (
//           <div key={drone.droneId} className="drone-card">
//             {drone.image && (
//               <img src={drone.image} alt={drone.name} className="drone-image" />
//             )}
//             <h3>{drone.name}</h3>
//             <p><strong>Drone ID:</strong> {drone.droneId}</p>
//             <p><strong>Seller ID:</strong> {drone.sellerId}</p>
//             <p><strong>Seller Email:</strong> {drone.sellerInfo?.email}</p>
//             <p><strong>Seller Phone:</strong> {drone.sellerInfo?.phoneNumber}</p>
//             <p><strong>Brand:</strong> {drone.brand}</p>
//             <p><strong>UIN:</strong> {drone.uin}</p>
//             <p><strong>Price:</strong> ₹{drone.price}</p>
//             <p><strong>Description:</strong> {drone.description}</p>
//             <p><strong>Status:</strong> {drone.status}</p>
//
//             <div className="actions">
//               <button
//                 className="approve-btn"
//                 onClick={() => handleApproval(drone.droneId, "approved")}
//               >
//                 ✅ Approve
//               </button>
//               <button
//                 className="reject-btn"
//                 onClick={() => handleApproval(drone.droneId, "rejected")}
//               >
//                 ❌ Reject
//               </button>
//             </div>
//           </div>
//         ))}
//       </div>
//     </div>
//   );
// }
//
// export default PendingDrones;

// import React, { useState, useEffect } from "react";
// import { useNavigate } from "react-router-dom";
// import "../styles/Page.css";
//
// const GRAPHQL_URL = "http://192.168.0.183:5001/graphql";
//
// function PendingDrones() {
//   const [drones, setDrones] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//   const navigate = useNavigate();
//
//   const fetchDrones = async () => {
//     setLoading(true);
//     setError(null);
//
//     const query = `
//       query {
//         drones {
//           droneId
//           name
//           brand
//           uin
//           price
//           description
//           image
//           status
//           sellerId
//           sellerInfo {
//             email
//             phoneNumber
//           }
//         }
//       }
//     `;
//
//     try {
//       const response = await fetch(GRAPHQL_URL, {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify({ query }),
//       });
//
//       const result = await response.json();
//       if (result.errors) {
//         setError(result.errors[0].message);
//       } else {
//         const pending = result.data.drones.filter(
//           (d) => d.status && d.status.toLowerCase() === "pending"
//         );
//         setDrones(pending);
//       }
//     } catch (err) {
//       setError("Network error: " + err.message);
//     } finally {
//       setLoading(false);
//     }
//   };
//
//   useEffect(() => {
//     fetchDrones();
//   }, []);
//
//   const handleApproval = async (droneId, status) => {
//     const mutation = `
//       mutation {
//         updateDroneStatus(droneId: "${droneId}", status: "${status}") {
//           droneId
//           status
//         }
//       }
//     `;
//
//     try {
//       const response = await fetch(GRAPHQL_URL, {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify({ query: mutation }),
//       });
//
//       const result = await response.json();
//
//       if (result.errors) {
//         alert("Error: " + result.errors[0].message);
//       } else {
//         // ✅ Remove approved/rejected drone from pending list instantly
//         setDrones((prev) => prev.filter((d) => d.droneId !== droneId));
//
//         // ✅ Navigate to the correct page
//         if (status === "approved") {
//           navigate("/approval");
//         } else {
//           navigate("/rejected");
//         }
//       }
//     } catch (err) {
//       console.error("❌ Network error:", err);
//       alert("Network error: " + err.message);
//     }
//   };
//
//   if (loading) return <p>Loading drones...</p>;
//   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
//
//   return (
//     <div className="page">
//       <h2>🛸 Pending Drone Approvals</h2>
//       <div className="drone-cards">
//         {drones.length === 0 && <p>No pending drones.</p>}
//
//         {drones.map((drone) => (
//           <div key={drone.droneId} className="drone-card">
//             {drone.image && (
//               <img src={drone.image} alt={drone.name} className="drone-image" />
//             )}
//             <h3>{drone.name}</h3>
//             <p><strong>Drone ID:</strong> {drone.droneId}</p>
//             <p><strong>Seller ID:</strong> {drone.sellerId}</p>
//             <p><strong>Seller Email:</strong> {drone.sellerInfo?.email}</p>
//             <p><strong>Seller Phone:</strong> {drone.sellerInfo?.phoneNumber}</p>
//             <p><strong>Brand:</strong> {drone.brand}</p>
//             <p><strong>UIN:</strong> {drone.uin}</p>
//             <p><strong>Price:</strong> ₹{drone.price}</p>
//             <p><strong>Description:</strong> {drone.description}</p>
//             <p><strong>Status:</strong> {drone.status}</p>
//
//             <div className="actions">
//               <button
//                 className="approve-btn"
//                 onClick={() => handleApproval(drone.droneId, "approved")}
//               >
//                 ✅ Approve
//               </button>
//               <button
//                 className="reject-btn"
//                 onClick={() => handleApproval(drone.droneId, "rejected")}
//               >
//                 ❌ Reject
//               </button>
//             </div>
//           </div>
//         ))}
//       </div>
//     </div>
//   );
// }
//
// export default PendingDrones;

import React, { useState, useEffect } from "react";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

export default function PendingDrones() {
  const [drones, setDrones] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchDrones = async () => {
      setLoading(true);
      try {
        const query = `
          query {
            drones {
              droneId
              name
              brand
              uin
              price
              description
              image
              status
              sellerInfo { email phoneNumber }
            }
          }
        `;
        const res = await fetch(GRAPHQL_URL, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ query }),
        });
        const result = await res.json();
        if (result.errors) setError(result.errors[0].message);
        else
          setDrones(
            result.data.drones.filter(
              (d) => d.status.toLowerCase() === "pending"
            )
          );
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };
    fetchDrones();
  }, []);

  const handleStatus = async (uin, status) => {
    const mutation = `
      mutation {
        updateDroneStatus(uin: "${uin}", status: "${status}") {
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
      if (result.errors) {
        console.error(result.errors);
        alert(result.errors[0].message);
      } else {
        setDrones((prev) => prev.filter((d) => d.uin !== uin));
      }
    } catch (err) {
      alert("Failed to update drone status: " + err.message);
    }
  };

  const handleDelete = async (uin) => {
    if (!window.confirm("Delete this drone?")) return;

    const mutation = `
      mutation {
        deleteDrone(uin: "${uin}") {
          uin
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
      if (result.errors) {
        console.error(result.errors);
        alert(result.errors[0].message);
      } else {
        setDrones((prev) => prev.filter((d) => d.uin !== uin));
      }
    } catch (err) {
      alert("Failed to delete drone: " + err.message);
    }
  };

  if (loading) return <p>Loading...</p>;
  if (error) return <p style={{ color: "red" }}>{error}</p>;

  return (
    <div>
      <h2>Pending Drones</h2>
      {drones.length === 0 && <p>No pending drones</p>}
     {drones.map((drone) => (
       <div
         key={drone.uin}
         style={{
           border: "1px solid #ccc",
           padding: "10px",
           margin: "10px 0",
         }}
       >
         <h3>{drone.name}</h3>
         <p>UIN: {drone.uin}</p>
         <p>Brand: {drone.brand}</p>
         <p>Price: {drone.price}</p>
         <p>Seller Email: {drone.sellerInfo?.email}</p>
         <p>Seller Phone: {drone.sellerInfo?.phoneNumber}</p>
         <button onClick={() => handleStatus(drone.uin, "approved")}>
           Approve
         </button>
         <button onClick={() => handleStatus(drone.uin, "rejected")}>
           Reject
         </button>
         <button onClick={() => handleDelete(drone.uin)}>Delete</button>
       </div>
     ))}

    </div>
  );
}
