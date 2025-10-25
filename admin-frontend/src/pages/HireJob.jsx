import React, { useState, useEffect } from "react";
import "../styles/HireJob.css";

const GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

function HireJobsDashboard() {
  const [jobs, setJobs] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchJobs = async () => {
      setLoading(true);
      setError(null);

      const query = `
        query {
          jobs {
            jobId
            jobName
            companyName
            jobType
            experience
            location
            salary
            description
            requirement
            status
            sellerId
            email
            phoneNumber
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
        else setJobs(result.data.jobs);
      } catch (err) {
        setError("Network error: " + err.message);
      } finally {
        setLoading(false);
      }
    };

    fetchJobs();
  }, []);

  const handleApproval = async (jobId, status) => {
    const mutation = `
      mutation {
        updateStatus(jobId: "${jobId}", status: "${status}") {
          jobId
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
        console.error("GraphQL error:", result.errors);
      } else {
        setJobs(prev =>
          prev.map(j => (j.jobId === jobId ? { ...j, status } : j))
        );
      }
    } catch (err) {
      console.error("Error updating job status:", err);
    }
  };

  if (loading) return <p className="loading">Loading jobs...</p>;
  if (error) return <p className="error">Error: {error}</p>;

  return (
    <div className="hire-jobs-page">
      <h2>💼 Hire Jobs Dashboard</h2>
      <div className="jobs-grid">
        {jobs.length === 0 && <p>No jobs to display.</p>}
        {jobs.map(job => (
          <div key={job.jobId} className="job-card">
            <h3>{job.jobName}</h3>
            <p><strong>Job ID:</strong> {job.jobId}</p>
            <p><strong>Company:</strong> {job.companyName}</p>
            <p><strong>Type:</strong> {job.jobType}</p>
            <p><strong>Experience:</strong> {job.experience}</p>
            <p><strong>Location:</strong> {job.location}</p>
            <p><strong>Salary:</strong> {job.salary}</p>
            <p><strong>Description:</strong> {job.description}</p>
            <p><strong>Requirement:</strong> {job.requirement}</p>
            <p><strong>Seller ID:</strong> {job.sellerId}</p>
            <p><strong>Email:</strong> {job.email}</p>
            <p><strong>Phone:</strong> {job.phoneNumber}</p>
            <p><strong>Status:</strong> {job.status}</p>

            {job.status?.toLowerCase() === "pending" && (
              <div className="job-actions">
                <button
                  onClick={() => handleApproval(job.jobId, "approved")}
                >
                  ✅ Approve
                </button>
                <button
                  onClick={() => handleApproval(job.jobId, "rejected")}
                >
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

export default HireJobsDashboard;
