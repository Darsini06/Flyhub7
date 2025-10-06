import Navbar from "./Navbar";
import Cards from "./Cards";
import Charts from "./Charts";
import Activity from "./Activity";
import "../App.css";

function Dashboard() {
  return (
    <div className="dashboard-container">
      {/* Sidebar is removed because Layout already includes it */}
      <main className="main-content">
        <Navbar />
        <Cards />
        <Charts />
        <Activity />
      </main>
    </div>
  );
}

export default Dashboard;