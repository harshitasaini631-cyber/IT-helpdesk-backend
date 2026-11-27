import { useState } from "react";
import { NavLink, Outlet } from "react-router-dom";
import { useAuth } from "../auth";

const NAV = [
  { to: "/", label: "Dashboard", end: true },
  { to: "/tickets", label: "Tickets" },
  { to: "/problems", label: "Problems" },
  { to: "/assets", label: "Assets" },
  { to: "/services", label: "Services" },
  { to: "/escalations", label: "Escalations", roles: [2, 3, 4, 5] },
  { to: "/sla", label: "SLA tracking", roles: [2, 3, 4, 5] },
  { to: "/technicians", label: "Technicians", roles: [2, 3, 4, 5] },
];

export default function Layout() {
  const { user, logout } = useAuth();
  const [open, setOpen] = useState(false);
  const items = NAV.filter((n) => !n.roles || n.roles.includes(user.role_id));

  return (
    <div className="shell">
      <aside className={`side ${open ? "open" : ""}`}>
        <div className="brand"><span className="brand-mark">IT</span> Helpdesk</div>
        <nav className="nav" onClick={() => setOpen(false)}>
          {items.map((n) => (
            <NavLink key={n.to} to={n.to} end={n.end}>{n.label}</NavLink>
          ))}
        </nav>
        <div className="side-foot">
          <b>{user.name}</b>
          <span className="small">{user.role_name}</span>
          <button onClick={logout}>Sign out</button>
        </div>
      </aside>
      <main className="main">
        <button className="btn menu-btn" onClick={() => setOpen(!open)} aria-label="Toggle menu">Menu</button>
        <Outlet />
      </main>
    </div>
  );
}
