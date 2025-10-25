import { Link } from "react-router-dom";
import { FaUserFriends, FaPlane, FaCogs, FaHome,FaTools,FaTimesCircle,FaRegNewspaper,FaServicestack  } from "react-icons/fa";
import "../styles/Sidebar.css";

function Sidebar() {
  return (
    <aside className="sidebar">
      <div className="sidebar-header">⚡ Admin Panel</div>
      <nav className="sidebar-nav">
        <ul>
          <li><Link to="/"><FaHome /> Dashboard</Link></li>
          <li><Link to="/users"><FaUserFriends /> Users</Link></li>
          <li><Link to="/reports">< FaPlane  /> Drones</Link></li>
           <li><Link to="/Parts"><FaCogs/> Parts</Link></li>
            <li><Link to="/accessories"><FaTools /> Accessories</Link></li>
            <li><Link to="/regulatory"><FaRegNewspaper /> Regulatory</Link></li>
             <li><Link to="/rentals"><FaRegNewspaper /> Rentals</Link></li>
            <li><Link to="/services"><FaServicestack /> Services</Link></li>
<li><Link to="/approval"><FaServicestack /> Approved</Link></li>
             <li><Link to="/rejected"><FaTimesCircle /> Rejected</Link></li>
 <li><Link to="/pilot"><FaTimesCircle />Pilots</Link></li>
  <li><Link to="/job"><FaTimesCircle />Jobs</Link></li>
          <li><Link to="/settings"><FaCogs /> Settings</Link></li>
        </ul>
      </nav>
    </aside>
  );
}

export default Sidebar;