// import React, { useState, useEffect } from "react";
// import "../styles/Page.css";
//
// const GRAPHQL_URL = "http://127.0.0.1:5001/graphql"; // Your GraphQL endpoint
//
// function Parts() {
//   const [parts, setParts] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [error, setError] = useState(null);
//
//   // Fetch parts from backend GraphQL API
//   useEffect(() => {
//     const fetchParts = async () => {
//       setLoading(true);
//       setError(null);
//
//       const query = `
//         query {
//           parts {
//             id
//             name
//             brand
//             price
//             description
//             image
//             status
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
//
//         if (result.errors) {
//           setError(result.errors[0].message);
//           console.error("GraphQL errors:", result.errors);
//         } else {
//           const rejectedParts = JSON.parse(localStorage.getItem("rejectedParts")) || [];
//           const filteredParts = result.data.parts.filter(
//             (part) => !rejectedParts.some((p) => p.id === part.id)
//           );
//           setParts(filteredParts);
//         }
//       } catch (err) {
//         setError("Network error: " + err.message);
//         console.error("Fetch error:", err);
//       } finally {
//         setLoading(false);
//       }
//     };
//
//     fetchParts();
//   }, []);
//
//   // Approve or reject part via GraphQL mutation
//   const handleApproval = async (id, status) => {
//     const mutation = `
//       mutation {
//         updatePartStatus(id: "${id}", status: "${status}") {
//           id
//           name
//           brand
//
//           price
//           description
//           image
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
//         console.error("GraphQL errors:", result.errors);
//       } else {
//         const updatedPart = result.data.updatePartStatus;
//
//         // Update state
//         setParts((prev) =>
//           prev
//             .map((part) => (part.id === id ? { ...part, status: updatedPart.status } : part))
//             .filter((part) => part.status !== "rejected") // remove rejected
//         );
//
//         // Store rejected parts in localStorage
//         if (status === "rejected") {
//           const storedRejected = JSON.parse(localStorage.getItem("rejectedParts")) || [];
//           if (!storedRejected.find((p) => p.id === updatedPart.id)) {
//             storedRejected.push(updatedPart);
//             localStorage.setItem("rejectedParts", JSON.stringify(storedRejected));
//           }
//         }
//       }
//     } catch (err) {
//       console.error("Error updating part status:", err);
//     }
//   };
//
//   if (loading) return <p>Loading parts...</p>;
//   if (error) return <p style={{ color: "red" }}>Error: {error}</p>;
//
//   return (
//     <div className="page">
//       <h2>🛠️ Parts Approval Dashboard</h2>
//       <div className="drone-cards">
//         {parts.length === 0 && <p>No parts to approve.</p>}
//         {parts.map((part) => (
//           <div key={part.id} className="drone-card">
//             <img src={part.image} alt={part.name} className="drone-image" />
//             <h3>{part.name}</h3>
//             <p><strong>Brand:</strong> {part.brand}</p>
//             <p><strong>Part Number:</strong> {part.partNumber}</p>
//             <p><strong>Price:</strong> ${part.price}</p>
//             <p><strong>Description:</strong> {part.description}</p>
//             <p><strong>Status:</strong> {part.status}</p>
//
//             {part.status.toLowerCase() === "pending" && (
//               <div className="actions">
//                 <button onClick={() => handleApproval(part.id, "approved")}>✅ Approve</button>
//                 <button onClick={() => handleApproval(part.id, "rejected")}>❌ Reject</button>
//               </div>
//             )}
//           </div>
//         ))}
//       </div>
//     </div>
//   );
// }
//
// export default Parts;

import React, { useState, useEffect } from "react";
import "../styles/Page.css";

const GRAPHQL_URL = "http://127.0.0.1:5001/graphql"; // Your GraphQL endpoint

function Parts() {
  const [parts, setParts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch parts from backend GraphQL API
  useEffect(() => {
    const fetchParts = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          parts {
            id
            partId       # ✅ Include custom partId
            name
            brand
            price
            description
            image
            status
            quantity    # ✅ Include quantity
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
          const rejectedParts = JSON.parse(localStorage.getItem("rejectedParts")) || [];
          const filteredParts = result.data.parts.filter(
            (part) => !rejectedParts.some((p) => p.id === part.id)
          );
          setParts(filteredParts);
        }
      } catch (err) {
        setError("Network error: " + err.message);
        console.error("Fetch error:", err);
      } finally {
        setLoading(false);
      }
    };

    fetchParts();
  }, []);

  // Approve or reject part via GraphQL mutation
  const handleApproval = async (id, status) => {
    const mutation = `
      mutation {
        updatePartStatus(id: "${id}", status: "${status}") {
          id
          partId       # ✅ Include partId in response
          name
          brand
          price
          description
          image
          status
          quantity    # ✅ Include quantity in response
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
        const updatedPart = result.data.updatePartStatus;

        // Update state
        setParts((prev) =>
          prev
            .map((part) => (part.id === id ? { ...part, status: updatedPart.status } : part))
            .filter((part) => part.status !== "rejected") // remove rejected
        );

        // Store rejected parts in localStorage
        if (status === "rejected") {
          const storedRejected = JSON.parse(localStorage.getItem("rejectedParts")) || [];
          if (!storedRejected.find((p) => p.id === updatedPart.id)) {
            storedRejected.push(updatedPart);
            localStorage.setItem("rejectedParts", JSON.stringify(storedRejected));
          }
        }
      }
    } catch (err) {
      console.error("Error updating part status:", err);
    }
  };

  if (loading) return <p>Loading parts...</p>;
  if (error) return <p style={{ color: "red" }}>Error: {error}</p>;

  return (
    <div className="page">
      <h2>🛠️ Parts Approval Dashboard</h2>
      <div className="drone-cards">
        {parts.length === 0 && <p>No parts to approve.</p>}
        {parts.map((part) => (
          <div key={part.id} className="drone-card">
            <img src={part.image} alt={part.name} className="drone-image" />
            <h3>{part.name}</h3>
            <p><strong>Part ID:</strong> {part.partId}</p> {/* ✅ Display partId */}
            <p><strong>Brand:</strong> {part.brand}</p>
            <p><strong>Price:</strong> ${part.price}</p>
            <p><strong>Quantity:</strong> {part.quantity}</p> {/* ✅ Display quantity */}
            <p><strong>Description:</strong> {part.description}</p>
            <p><strong>Status:</strong> {part.status}</p>

            {part.status.toLowerCase() === "pending" && (
              <div className="actions">
                <button onClick={() => handleApproval(part.id, "approved")}>✅ Approve</button>
                <button onClick={() => handleApproval(part.id, "rejected")}>❌ Reject</button>
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default Parts;
