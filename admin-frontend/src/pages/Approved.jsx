// // // import React, { useState, useEffect } from "react";
// // // import "../styles/Approved.css";
// // //
// // // const GRAPHQL_URL = "http://192.168.0.183:5001/graphql"; // your GraphQL backend URL
// // //
// // // function Approved() {
// // //   const [activeType, setActiveType] = useState("drone"); // drone / accessory / part / service / rental
// // //   const [items, setItems] = useState([]);
// // //   const [loading, setLoading] = useState(true);
// // //   const [error, setError] = useState(null);
// // //
// // //   // Fetch approved items from backend
// // //   const fetchApprovedItems = async (type) => {
// // //     setLoading(true);
// // //     setError(null);
// // //
// // //     const queryName = {
// // //       drone: "drones",
// // //       accessory: "accessories",
// // //       part: "parts",
// // //       service: "services",
// // //       rental: "rentals",
// // //     }[type];
// // //
// // //     const queryFields = `
// // //
// // //       name
// // //       brand
// // //       price
// // //       description
// // //       image
// // //       status
// // //       sellerId
// // //       # 👇 optional seller info if exists in schema
// // //       sellerInfo {
// // //         email
// // //         phoneNumber
// // //       }
// // //     `;
// // //
// // //     const query = `
// // //       query {
// // //         ${queryName} {
// // //           ${queryFields}
// // //         }
// // //       }
// // //     `;
// // //
// // //     try {
// // //       const response = await fetch(GRAPHQL_URL, {
// // //         method: "POST",
// // //         headers: { "Content-Type": "application/json" },
// // //         body: JSON.stringify({ query }),
// // //       });
// // //
// // //       const result = await response.json();
// // //       console.log("GraphQL result:", result);
// // //
// // //       if (result.errors) {
// // //         console.error("GraphQL errors:", result.errors);
// // //         setError(result.errors[0].message);
// // //       } else if (!result.data || !result.data[queryName]) {
// // //         setError("Invalid response from server");
// // //       } else {
// // //         // Filter approved items safely
// // //         const approvedItems = result.data[queryName].filter(
// // //           (item) => item.status && item.status.toLowerCase() === "approved"
// // //         );
// // //         setItems(approvedItems);
// // //       }
// // //     } catch (err) {
// // //       console.error("Network error:", err);
// // //       setError("Network error: " + err.message);
// // //     } finally {
// // //       setLoading(false);
// // //     }
// // //   };
// // //
// // //   // Delete handler
// // //   const handleDelete = async (id) => {
// // //     if (!window.confirm("Are you sure you want to delete this item?")) return;
// // //
// // //     const mutation = `
// // //       mutation {
// // //         deleteDrone(id: "${id}") {
// // //           message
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
// // //       console.log("Delete result:", result);
// // //
// // //       if (result.errors) {
// // //         alert("Error deleting item: " + result.errors[0].message);
// // //       } else {
// // //         alert("Item deleted successfully");
// // //         fetchApprovedItems(activeType);
// // //       }
// // //     } catch (err) {
// // //       alert("Network error: " + err.message);
// // //     }
// // //   };
// // //
// // //   useEffect(() => {
// // //     fetchApprovedItems(activeType);
// // //   }, [activeType]);
// // //
// // //   if (loading) return <div className="loading">Loading approved {activeType}s...</div>;
// // //   if (error) return <div className="error">Error: {error}</div>;
// // //
// // //   return (
// // //     <div className="approved-container">
// // //       <h1>Approved Items</h1>
// // //
// // //       <div className="tabs">
// // //         {["drone", "accessory", "part", "service", "rental"].map((type) => (
// // //           <button
// // //             key={type}
// // //             className={activeType === type ? "active" : ""}
// // //             onClick={() => setActiveType(type)}
// // //           >
// // //             {type.charAt(0).toUpperCase() + type.slice(1)}
// // //           </button>
// // //         ))}
// // //       </div>
// // //
// // //       {items.length === 0 ? (
// // //         <p>No approved {activeType}s found.</p>
// // //       ) : (
// // //         <div className="card-grid">
// // //           {items.map((item) => (
// // //             <div key={item.id || item.droneId} className="card">
// // //               <img src={item.image} alt={item.name} />
// // //               <h3>{item.name}</h3>
// // //               <p><strong>Brand:</strong> {item.brand}</p>
// // //               <p><strong>Price:</strong> ₹{item.price}</p>
// // //               <p><strong>Status:</strong> {item.status}</p>
// // //               <p><strong>Seller ID:</strong> {item.sellerId}</p>
// // //
// // //               {/* ✅ show seller contact if available */}
// // //               {item.sellerInfo && (
// // //                 <div className="seller-info">
// // //                   <p><strong>Email:</strong> {item.sellerInfo.email}</p>
// // //                   <p><strong>Phone:</strong> {item.sellerInfo.phoneNumber}</p>
// // //                 </div>
// // //               )}
// // //
// // //               <button
// // //                 className="delete-btn"
// // //                 onClick={() => handleDelete(item.id || item.droneId)}
// // //               >
// // //                 🗑 Delete
// // //               </button>
// // //             </div>
// // //           ))}
// // //         </div>
// // //       )}
// // //     </div>
// // //   );
// // // }
// // //
// // // export default Approved;
// //
// // import React, { useState, useEffect } from "react";
// // import "../styles/Approved.css";
// //
// // const GRAPHQL_URL = "http://192.168.0.183:5001/graphql"; // ✅ GraphQL backend URL
// //
// // function Approved() {
// //   const [activeType, setActiveType] = useState("drone"); // drone / accessory / part / service / rental
// //   const [items, setItems] = useState([]);
// //   const [loading, setLoading] = useState(true);
// //   const [error, setError] = useState(null);
// //
// //   // ✅ Map type to GraphQL collection name
// //   const queryNameMap = {
// //     drone: "drones",
// //     accessory: "accessories",
// //     part: "parts",
// //     service: "services",
// //     rental: "rentals",
// //   };
// //
// //   // ✅ Map type to delete mutation
// //   const deleteMutationMap = {
// //     drone: "deleteDrone",
// //     accessory: "deleteAccessory",
// //     part: "deletePart",
// //     service: "deleteService",
// //     rental: "deleteRental",
// //   };
// //
// //   // ✅ GraphQL fields for fetching data
// //   const queryFields = `
// //     droneId
// //     name
// //     brand
// //     price
// //     description
// //     image
// //     status
// //     sellerId
// //     sellerInfo {
// //       email
// //       phoneNumber
// //     }
// //   `;
// //
// //   // ✅ Fetch approved items from backend
// //   const fetchApprovedItems = async (type) => {
// //     setLoading(true);
// //     setError(null);
// //
// //     const queryName = queryNameMap[type];
// //
// //     const query = `
// //       query {
// //         ${queryName} {
// //           ${queryFields}
// //         }
// //       }
// //     `;
// //
// //     try {
// //       const response = await fetch(GRAPHQL_URL, {
// //         method: "POST",
// //         headers: { "Content-Type": "application/json" },
// //         body: JSON.stringify({ query }),
// //       });
// //
// //       const result = await response.json();
// //       console.log("✅ GraphQL result:", result);
// //
// //       if (result.errors) {
// //         console.error("GraphQL errors:", result.errors);
// //         setError(result.errors[0].message);
// //       } else if (!result.data || !result.data[queryName]) {
// //         setError("Invalid response from server");
// //       } else {
// //         const approvedItems = result.data[queryName].filter(
// //           (item) => item.status && item.status.toLowerCase() === "approved"
// //         );
// //         setItems(approvedItems);
// //       }
// //     } catch (err) {
// //       console.error("❌ Network error:", err);
// //       setError("Network error: " + err.message);
// //     } finally {
// //       setLoading(false);
// //     }
// //   };
// //
// //   // ✅ Delete handler based on type
// //   const handleDelete = async (droneId) => {
// //     if (!window.confirm("Are you sure you want to delete this item?")) return;
// //
// //     const mutationName = deleteMutationMap[activeType];
// //
// //     const mutation = `
// //       mutation {
// //         ${mutationName}(droneId: "${droneId}") {
// //           message
// //         }
// //       }
// //     `;
// //
// //     try {
// //       const response = await fetch(GRAPHQL_URL, {
// //         method: "POST",
// //         headers: { "Content-Type": "application/json" },
// //         body: JSON.stringify({ query: mutation }),
// //       });
// //
// //       const result = await response.json();
// //       console.log("🗑 Delete result:", result);
// //
// //       if (result.errors) {
// //         alert("Error deleting item: " + result.errors[0].message);
// //       } else {
// //         alert("Item deleted successfully ✅");
// //         fetchApprovedItems(activeType);
// //       }
// //     } catch (err) {
// //       alert("Network error: " + err.message);
// //     }
// //   };
// //
// //   useEffect(() => {
// //     fetchApprovedItems(activeType);
// //   }, [activeType]);
// //
// //   if (loading) return <div className="loading">Loading approved {activeType}s...</div>;
// //   if (error) return <div className="error">Error: {error}</div>;
// //
// //   return (
// //     <div className="approved-container">
// //       <h1>✅ Approved Items</h1>
// //
// //       {/* ✅ Tabs for item type */}
// //       <div className="tabs">
// //         {["drone", "accessory", "part", "service", "rental"].map((type) => (
// //           <button
// //             key={type}
// //             className={activeType === type ? "active" : ""}
// //             onClick={() => setActiveType(type)}
// //           >
// //             {type.charAt(0).toUpperCase() + type.slice(1)}
// //           </button>
// //         ))}
// //       </div>
// //
// //       {items.length === 0 ? (
// //         <p>No approved {activeType}s found.</p>
// //       ) : (
// //         <div className="card-grid">
// //           {items.map((item) => (
// //             <div key={item.droneId} className="card">
// //               {item.image && <img src={item.image} alt={item.name} />}
// //               <h3>{item.name}</h3>
// //               <p><strong>Brand:</strong> {item.brand}</p>
// //               <p><strong>Price:</strong> ₹{item.price}</p>
// //               <p><strong>Status:</strong> {item.status}</p>
// //               <p><strong>Drone ID:</strong> {item.droneId}</p>
// //               <p><strong>Seller ID:</strong> {item.sellerId}</p>
// //
// //               {/* ✅ Seller info */}
// //               {item.sellerInfo && (
// //                 <div className="seller-info">
// //                   <p><strong>Email:</strong> {item.sellerInfo.email}</p>
// //                   <p><strong>Phone:</strong> {item.sellerInfo.phoneNumber}</p>
// //                 </div>
// //               )}
// //
// //               <button
// //                 className="delete-btn"
// //                 onClick={() => handleDelete(item.droneId)}
// //               >
// //                 🗑 Delete
// //               </button>
// //             </div>
// //           ))}
// //         </div>
// //       )}
// //     </div>
// //   );
// // }
// //
// // export default Approved;
// //
// import React, { useState, useEffect } from "react";
// import { useLocation } from "react-router-dom";
// import "../styles/Approved.css";
//
// const GRAPHQL_URL = "http://192.168.0.183:5001/graphql"; // ✅ GraphQL backend URL
//
// function Approved() {
//   const location = useLocation();
//   const passedDrone = location.state?.approvedDrone || null;
//
//   const [activeType, setActiveType] = useState("drone"); // drone / accessory / part / service / rental
//   const [items, setItems] = useState(passedDrone ? [passedDrone] : []);
//   const [loading, setLoading] = useState(!passedDrone);
//   const [error, setError] = useState(null);
//
//   // ✅ Map type to GraphQL collection name
//   const queryNameMap = {
//     drone: "drones",
//     accessory: "accessories",
//     part: "parts",
//     service: "services",
//     rental: "rentals",
//   };
//
//   // ✅ Map type to delete mutation
//   const deleteMutationMap = {
//     drone: "deleteDrone",
//     accessory: "deleteAccessory",
//     part: "deletePart",
//     service: "deleteService",
//     rental: "deleteRental",
//   };
//
//   // ✅ GraphQL fields for fetching data
//   const queryFields = `
//     droneId
//     name
//     brand
//     price
//     description
//     image
//     status
//     sellerId
//     sellerInfo {
//       email
//       phoneNumber
//     }
//   `;
//
//   // ✅ Fetch approved items from backend
//   const fetchApprovedItems = async (type) => {
//     setLoading(true);
//     setError(null);
//
//     const queryName = queryNameMap[type];
//
//     const query = `
//       query {
//         ${queryName} {
//           ${queryFields}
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
//       console.log("✅ GraphQL result:", result);
//
//       if (result.errors) {
//         setError(result.errors[0].message);
//       } else if (!result.data || !result.data[queryName]) {
//         setError("Invalid response from server");
//       } else {
//         const approvedItems = result.data[queryName].filter(
//           (item) => item.status && item.status.toLowerCase() === "approved"
//         );
//
//         // ✅ Merge passedDrone if exists and avoid duplicates
//         if (passedDrone && type === "drone") {
//           const exists = approvedItems.some((d) => d.droneId === passedDrone.droneId);
//           if (!exists) approvedItems.unshift(passedDrone);
//         }
//
//         setItems(approvedItems);
//       }
//     } catch (err) {
//       setError("Network error: " + err.message);
//     } finally {
//       setLoading(false);
//     }
//   };
//
//   // ✅ Delete handler based on type
//   const handleDelete = async (droneId) => {
//     if (!window.confirm("Are you sure you want to delete this item?")) return;
//
//     const mutationName = deleteMutationMap[activeType];
//
//     const mutation = `
//       mutation {
//         ${mutationName}(droneId: "${droneId}") {
//           message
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
//       console.log("🗑 Delete result:", result);
//
//       if (result.errors) {
//         alert("Error deleting item: " + result.errors[0].message);
//       } else {
//         alert("Item deleted successfully ✅");
//         fetchApprovedItems(activeType);
//       }
//     } catch (err) {
//       alert("Network error: " + err.message);
//     }
//   };
//
//   useEffect(() => {
//     fetchApprovedItems(activeType);
//   }, [activeType]);
//
//   if (loading) return <div className="loading">Loading approved {activeType}s...</div>;
//   if (error) return <div className="error">Error: {error}</div>;
//
//   return (
//     <div className="approved-container">
//       <h1>✅ Approved Items</h1>
//
//       {/* ✅ Tabs for item type */}
//       <div className="tabs">
//         {["drone", "accessory", "part", "service", "rental"].map((type) => (
//           <button
//             key={type}
//             className={activeType === type ? "active" : ""}
//             onClick={() => setActiveType(type)}
//           >
//             {type.charAt(0).toUpperCase() + type.slice(1)}
//           </button>
//         ))}
//       </div>
//
//       {items.length === 0 ? (
//         <p>No approved {activeType}s found.</p>
//       ) : (
//         <div className="card-grid">
//           {items.map((item) => (
//             <div key={item.droneId} className="card">
//               {item.image && <img src={item.image} alt={item.name} />}
//               <h3>{item.name}</h3>
//               <p><strong>Brand:</strong> {item.brand}</p>
//               <p><strong>Price:</strong> ₹{item.price}</p>
//               <p><strong>Status:</strong> {item.status}</p>
//               <p><strong>Drone ID:</strong> {item.droneId}</p>
//               <p><strong>Seller ID:</strong> {item.sellerId}</p>
//
//               {item.sellerInfo && (
//                 <div className="seller-info">
//                   <p><strong>Email:</strong> {item.sellerInfo.email}</p>
//                   <p><strong>Phone:</strong> {item.sellerInfo.phoneNumber}</p>
//                 </div>
//               )}
//
//               <button
//                 className="delete-btn"
//                 onClick={() => handleDelete(item.droneId)}
//               >
//                 🗑 Delete
//               </button>
//             </div>
//           ))}
//         </div>
//       )}
//     </div>
//   );
// }
//
// export default Approved;
//
// import React, { useState, useEffect } from "react";
// import { useLocation } from "react-router-dom";
// import "../styles/Approved.css";
//
// const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
//
// function Approved() {
//   const location = useLocation();
//   const [approvedDrones, setApprovedDrones] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//
//   // If coming from navigation, add the newly approved drone
//   useEffect(() => {
//     const newDrone = location.state?.approvedDrone;
//     if (newDrone) setApprovedDrones((prev) => [newDrone, ...prev]);
//   }, [location.state]);
//
//   // Fetch all approved drones from backend
//   useEffect(() => {
//     const fetchApprovedDrones = async () => {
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
//           const approved = result.data.drones.filter(
//             (d) => d.status && d.status.toLowerCase() === "approved"
//           );
//           setApprovedDrones(approved);
//         }
//       } catch (err) {
//         setError("Network error: " + err.message);
//       } finally {
//         setLoading(false);
//       }
//     };
//
//     fetchApprovedDrones();
//   }, []);
//
//   const handleDelete = async (droneId) => {
//     if (!window.confirm("Are you sure you want to delete this drone?")) return;
//
//     const mutation = `
//       mutation {
//         deleteDrone(droneId: "${droneId}") {
//           droneId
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
//       if (result.errors) {
//         alert("Error deleting drone: " + result.errors[0].message);
//       } else {
//         alert("Drone deleted successfully ✅");
//         setApprovedDrones((prev) => prev.filter((d) => d.droneId !== droneId));
//       }
//     } catch (err) {
//       alert("Network error: " + err.message);
//     }
//   };
//
//   if (loading) return <div>Loading approved drones...</div>;
//   if (error) return <div style={{ color: "red" }}>Error: {error}</div>;
//
//   return (
//     <div className="approved-container">
//       <h1>✅ Approved Drones</h1>
//       {approvedDrones.length === 0 ? (
//         <p>No approved drones.</p>
//       ) : (
//         <div className="card-grid">
//           {approvedDrones.map((drone) => (
//             <div key={drone.droneId} className="card">
//               {drone.image && <img src={drone.image} alt={drone.name} />}
//               <h3>{drone.name}</h3>
//               <p><strong>Brand:</strong> {drone.brand}</p>
//               <p><strong>Price:</strong> ₹{drone.price}</p>
//               <p><strong>Status:</strong> {drone.status}</p>
//               <p><strong>Drone ID:</strong> {drone.droneId}</p>
//               <p><strong>Seller ID:</strong> {drone.sellerId}</p>
//               {drone.sellerInfo && (
//                 <div className="seller-info">
//                   <p><strong>Email:</strong> {drone.sellerInfo.email}</p>
//                   <p><strong>Phone:</strong> {drone.sellerInfo.phoneNumber}</p>
//                 </div>
//               )}
//               <button
//                 className="delete-btn"
//                 onClick={() => handleDelete(drone.droneId)}
//               >
//                 🗑 Delete
//               </button>
//             </div>
//           ))}
//         </div>
//       )}
//     </div>
//   );
// }
//
// export default Approved;
import React, { useState, useEffect } from "react";
import "../styles/Approved.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function Approved() {
  const [activeType, setActiveType] = useState("drone"); // drone / accessory / part / service / rental
  const [items, setItems] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // ✅ Fetch approved items
  const fetchApprovedItems = async (type) => {
    setLoading(true);
    setError(null);

    let queryName;
    switch (type) {
      case "drone":
        queryName = "drones";
        break;
      case "accessory":
        queryName = "accessories";
        break;
      case "part":
        queryName = "parts";
        break;
      case "service":
        queryName = "services";
        break;
      case "rental":
        queryName = "rentals";
        break;
      default:
        queryName = "drones";
    }

    const queryFields = `
      ${type === "drone" ? "droneId" : ""}
      ${type === "rental" ? "uin" : ""}
      name
      ${type === "drone" || type === "rental" ? "brand" : ""}
      ${type === "drone" ? "uin" : ""}
      ${type === "rental" ? "location pricePerHour pricePerDay" : ""}
      ${type === "service" ? "specificDrone experience location price" : ""}
      ${type !== "rental" && type !== "service" ? "price" : ""}
      description
      image
      status
    `;

    const query = `
      query {
        ${queryName} {
          ${queryFields}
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
      } else {
        const approvedItems = result.data[queryName].filter(
          (item) => item.status && item.status.toLowerCase() === "approved"
        );
        setItems(approvedItems);
      }
    } catch (err) {
      setError("Network error: " + err.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchApprovedItems(activeType);
  }, [activeType]);

  // 🗑 Delete Item
  const handleDelete = async (key) => {
    const mutationMap = {
      drone: "deleteDrone",
      accessory: "deleteAccessory",
      part: "deletePart",
      service: "deleteService",
      rental: "deleteRental",
    };
    const mutationName = mutationMap[activeType];

    // Choose the correct field name
    const idField = activeType === "drone" ? "droneId" : activeType === "rental" ? "uin" : "id";

    const mutation = `
      mutation {
        ${mutationName}(${idField}: "${key}") {
          ${idField}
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
      if (!result.errors) {
        setItems((prev) =>
          prev.filter((item) => {
            if (activeType === "drone") return item.droneId !== key;
            if (activeType === "rental") return item.uin !== key;
            return item.id !== key;
          })
        );
      } else {
        console.error(result.errors[0].message);
      }
    } catch (err) {
      console.error("Delete error:", err);
    }
  };

  if (loading) return <p>Loading approved {activeType}s...</p>;
  if (error) return <p style={{ color: "red" }}>Error: {error}</p>;

  return (
    <div className="page">
      <h2>✅ Approved Items</h2>

      {/* Toggle buttons for categories */}
      <div className="type-buttons">
        <button
          onClick={() => setActiveType("drone")}
          className={activeType === "drone" ? "active" : ""}
        >
          Drones
        </button>
        <button
          onClick={() => setActiveType("part")}
          className={activeType === "part" ? "active" : ""}
        >
          Parts
        </button>
        <button
          onClick={() => setActiveType("accessory")}
          className={activeType === "accessory" ? "active" : ""}
        >
          Accessories
        </button>
        <button
          onClick={() => setActiveType("service")}
          className={activeType === "service" ? "active" : ""}
        >
          Services
        </button>
        <button
          onClick={() => setActiveType("rental")}
          className={activeType === "rental" ? "active" : ""}
        >
          Rentals
        </button>
      </div>

      <div className="cards-container">
        {items.length === 0 && <p>No approved {activeType}s yet.</p>}
        {items.map((item) => {
          const key = activeType === "drone" ? item.droneId :
                      activeType === "rental" ? item.uin :
                      item.id;

          return (
            <div key={key} className="card">
              {item.image && <img src={item.image} alt={item.name} className="card-image" />}
              <h3>{item.name}</h3>

              {/* Drone or Rental Brand */}
              {(activeType === "drone" || activeType === "rental") && item.brand && (
                <p><strong>Brand:</strong> {item.brand}</p>
              )}

              {/* Drone UIN */}
              {activeType === "drone" && item.uin && (
                <p><strong>UIN:</strong> {item.uin}</p>
              )}

              {/* Service Details */}
              {activeType === "service" && (
                <>
                  <p><strong>Specific Drone:</strong> {item.specificDrone}</p>
                  <p><strong>Experience:</strong> {item.experience} years</p>
                  <p><strong>Location:</strong> {item.location}</p>
                  <p><strong>Price:</strong> ₹{item.price}</p>
                </>
              )}

              {/* Rental Details */}
              {activeType === "rental" && (
                <>
                  <p><strong>Location:</strong> {item.location}</p>
                  <p>
                    <strong>Price:</strong> ₹{item.pricePerHour}/hr • ₹{item.pricePerDay}/day
                  </p>
                </>
              )}

              {/* Common Fields */}
              {item.description && <p><strong>Description:</strong> {item.description}</p>}
              <p><strong>Status:</strong> ✅ Approved</p>

              <button className="delete-btn" onClick={() => handleDelete(key)}>🗑</button>
            </div>
          );
        })}
      </div>
    </div>
  );
}

export default Approved;

