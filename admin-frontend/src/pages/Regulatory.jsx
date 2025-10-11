import React, { useState } from "react";
import "../styles/Regulatory.css";

function RegulatoryPage() {
  const [image, setImage] = useState(null);
  const [description, setDescription] = useState("");
  const [submissions, setSubmissions] = useState([]);

  const handleImageChange = (e) => {
    const file = e.target.files[0];
    if (file) {
      setImage(URL.createObjectURL(file));
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    if (!description && !image) {
      alert("Please provide an image or description");
      return;
    }

    const newEntry = {
      id: Date.now(),
      image,
      description,
      date: new Date().toLocaleString(),
      isEditing: false,
    };

    setSubmissions([newEntry, ...submissions]);
    setImage(null);
    setDescription("");
  };

  const handleDelete = (id) => {
    setSubmissions(submissions.filter((entry) => entry.id !== id));
  };

  const handleEditToggle = (id) => {
    setSubmissions(
      submissions.map((entry) =>
        entry.id === id ? { ...entry, isEditing: !entry.isEditing } : entry
      )
    );
  };

  const handleSave = (id, newDesc) => {
    setSubmissions(
      submissions.map((entry) =>
        entry.id === id ? { ...entry, description: newDesc, isEditing: false } : entry
      )
    );
  };

  return (
    <div>
      <h2>Regulatory Submission</h2>
      <form className="regulatory-form" onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="imageUpload">Upload Image</label>
          <input
            type="file"
            id="imageUpload"
            accept="image/*"
            onChange={handleImageChange}
          />
          {image && (
            <div className="image-preview">
              <img src={image} alt="Preview" />
            </div>
          )}
        </div>

        <div className="form-group">
          <label htmlFor="description">Description</label>
          <textarea
            id="description"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            placeholder="Enter description..."
            rows="4"
          />
        </div>

        <button type="submit" className="submit-btn">
          Submit
        </button>
      </form>

      {/* Submissions List */}
      <div className="submissions-list">
        {submissions.map((entry) => (
          <div key={entry.id} className="submission-card">
            <div className="submission-header">
              <span className="submission-date">{entry.date}</span>
              <div>
                <button
                  className="edit-btn"
                  onClick={() => handleEditToggle(entry.id)}
                >
                  {entry.isEditing ? "Cancel" : "Edit"}
                </button>
                <button
                  className="delete-btn"
                  onClick={() => handleDelete(entry.id)}
                >
                  Delete
                </button>
              </div>
            </div>
            {entry.image && (
              <div className="image-preview">
                <img src={entry.image} alt="Uploaded" />
              </div>
            )}
            {entry.isEditing ? (
              <div className="edit-section">
                <textarea
                  defaultValue={entry.description}
                  onChange={(e) => (entry.tempDesc = e.target.value)}
                />
                <button
                  className="save-btn"
                  onClick={() => handleSave(entry.id, entry.tempDesc || entry.description)}
                >
                  Save
                </button>
              </div>
            ) : (
              <p className="submission-description">{entry.description}</p>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

export default RegulatoryPage;
