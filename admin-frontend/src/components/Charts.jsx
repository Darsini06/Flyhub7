import "../styles/Charts.css";
import {
  PieChart, Pie, Cell, ResponsiveContainer, Tooltip,
  LineChart, Line, XAxis, YAxis, CartesianGrid,
  BarChart, Bar, Legend,
  RadialBarChart, RadialBar
} from "recharts";

const pieData = [
  { name: "Active", value: 400 },
  { name: "Inactive", value: 100 },
  { name: "Pending", value: 200 },
];
const lineData = [
  { month: "Jan", users: 200 },
  { month: "Feb", users: 300 },
  { month: "Mar", users: 450 },
  { month: "Apr", users: 600 },
  { month: "May", users: 800 },
  { month: "Jun", users: 950 },
];
const barData = [
  { dept: "HR", revenue: 4000 },
  { dept: "IT", revenue: 7000 },
  { dept: "Sales", revenue: 10000 },
  { dept: "Finance", revenue: 5000 },
];
const radialData = [
  { name: "Tasks", value: 78, fill: "#9333ea" },
];
const COLORS = ["#9333ea", "#c084fc", "#a855f7"];

function Charts() {
  return (
    <div className="charts-grid">
      {/* Pie Chart */}
      <div className="chart-section">
        <h2>User Distribution</h2>
        <ResponsiveContainer width="100%" height={250}>
          <PieChart>
            <Pie
              data={pieData}
              cx="50%"
              cy="50%"
              labelLine={false}
              outerRadius={90}
              dataKey="value"
            >
              {pieData.map((entry, index) => (
                <Cell key={`cell-${index}`} fill={COLORS[index]} />
              ))}
            </Pie>
            <Tooltip />
          </PieChart>
        </ResponsiveContainer>
      </div>

      {/* Line Chart */}
      <div className="chart-section">
        <h2>User Growth</h2>
        <ResponsiveContainer width="100%" height={250}>
          <LineChart data={lineData}>
            <CartesianGrid strokeDasharray="3 3" />
            <XAxis dataKey="month" />
            <YAxis />
            <Tooltip />
            <Line type="monotone" dataKey="users" stroke="#9333ea" strokeWidth={3} />
          </LineChart>
        </ResponsiveContainer>
      </div>

      {/* Bar Chart */}
      <div className="chart-section">
        <h2>Revenue by Department</h2>
        <ResponsiveContainer width="100%" height={250}>
          <BarChart data={barData}>
            <CartesianGrid strokeDasharray="3 3" />
            <XAxis dataKey="dept" />
            <YAxis />
            <Tooltip />
            <Legend />
            <Bar dataKey="revenue" fill="#a855f7" radius={[8, 8, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>

      {/* Radial Progress */}
      <div className="chart-section">
        <h2>Task Completion</h2>
        <ResponsiveContainer width="100%" height={250}>
          <RadialBarChart
            cx="50%"
            cy="50%"
            innerRadius="60%"
            outerRadius="100%"
            barSize={20}
            data={radialData}
          >
            <RadialBar background dataKey="value" />
            <Tooltip />
          </RadialBarChart>
        </ResponsiveContainer>
        <p className="radial-text">78% Completed</p>
      </div>
    </div>
  );
}

export default Charts;
