import "../styles/Navbar.css";

function Navbar() {
  return (
    <header className="navbar">
      <h1>Dashboard</h1>
      <div className="profile">
        <span>Admin</span>
        <img src="https://i.pravatar.cc/40" alt="profile" />
      </div>
    </header>
  );
}

export default Navbar;
