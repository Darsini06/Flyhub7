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

function Accessories() {
  const [accessories, setAccessories] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  // Fetch accessories from backend GraphQL API
  useEffect(() => {
    const fetchAccessories = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          accessories {
            id
            name
            brand
            price
            description
            image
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

  // Approve or reject accessory via GraphQL mutation
  const handleApproval = async (id, status) => {
    const mutation = `
      mutation {
        updateAccessoryStatus(id: "${id}", status: "${status}") {
          id
          name
          brand
          price
          description
          image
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

        // Update state
        setAccessories((prev) =>
          prev
            .map((acc) => (acc.id === id ? { ...acc, status: updatedAccessory.status } : acc))
            .filter((acc) => acc.status !== "rejected") // remove rejected
        );

        // Store rejected accessories in localStorage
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
            <p><strong>Brand:</strong> {acc.brand}</p>
            <p><strong>Price:</strong> ${acc.price}</p>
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

