import "../styles/Cards.css";

function Cards() {
  return (
    <div className="cards">
      <div className="card purple">
        <h2>Total Users</h2>
        <p className="number">1,250</p>
        <span className="trend up">+12% ↑</span>
      </div>
      <div className="card gradient">
        <h2>No Of Drones</h2>
        <p className="number">32</p>
        <span className="trend down">-5% ↓</span>
      </div>
      <div className="card soft">
        <h2>Revenue</h2>
        <p className="number">$12,340</p>
        <span className="trend up">+8% ↑</span>
      </div>
    </div>
  );
}

export default Cards;
