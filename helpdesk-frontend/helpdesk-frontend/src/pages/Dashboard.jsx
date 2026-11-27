import { useEffect, useMemo, useState } from "react";
import { Link } from "react-router-dom";
import { api } from "../api";
import { useAuth } from "../auth";
import { ROLE, isOpen, hoursSince, duration, fmtDate } from "../constants";
import { PageHead, Spinner, ErrorNote, Empty, StatusBadge, PriorityBadge } from "../components/ui";

const STATUS_COLOR = { open: "#2457d6", assigned: "#5b7fe0", "in progress": "#d98e04", "on hold": "#9aa9b0", resolved: "#23825a", closed: "#7b8d95" };
const PRIORITY_COLOR = { critical: "#b8322a", urgent: "#b8322a", high: "#d98e04", medium: "#2457d6", low: "#8fa1a9" };
const colorFor = (map, k) => map[String(k).toLowerCase()] || "#8fa1a9";

function countBy(list, fn) {
  const m = {};
  list.forEach((x) => { const k = fn(x); m[k] = (m[k] || 0) + 1; });
  return Object.entries(m).sort((a, b) => b[1] - a[1]);
}

function DailyBars({ incidents }) {
  const days = useMemo(() => {
    const out = [];
    for (let i = 13; i >= 0; i--) {
      const d = new Date(); d.setHours(0, 0, 0, 0); d.setDate(d.getDate() - i);
      out.push({ d, n: 0 });
    }
    incidents.forEach((t) => {
      const c = new Date(t.created_at); c.setHours(0, 0, 0, 0);
      const slot = out.find((x) => x.d.getTime() === c.getTime());
      if (slot) slot.n++;
    });
    return out;
  }, [incidents]);
  const max = Math.max(1, ...days.map((x) => x.n));
  const W = 560, H = 150, bw = W / days.length;

  return (
    <svg viewBox={`0 0 ${W} ${H + 22}`} width="100%" role="img" aria-label="Tickets raised per day over the last 14 days">
      {days.map((x, i) => {
        const h = (x.n / max) * H;
        return (
          <g key={i}>
            <rect x={i * bw + 6} y={H - h} width={bw - 12} height={Math.max(h, 2)} rx="3" fill={x.n ? "#2457d6" : "#dbe3e6"}>
              <title>{x.d.toLocaleDateString()}: {x.n} ticket(s)</title>
            </rect>
            {x.n > 0 && <text x={i * bw + bw / 2} y={H - h - 5} textAnchor="middle" fontSize="11" fill="#5d727b">{x.n}</text>}
            {(i % 2 === 0 || i === days.length - 1) && (
              <text x={i * bw + bw / 2} y={H + 16} textAnchor="middle" fontSize="11" fill="#5d727b">{x.d.getDate()}</text>
            )}
          </g>
        );
      })}
    </svg>
  );
}

export default function Dashboard() {
  const { user } = useAuth();
  const rid = user.role_id;
  const [data, setData] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    let alive = true;
    const call = (cond, path) => (cond ? api(path) : Promise.resolve(null));
    Promise.allSettled([
      api("/incidents"),
      call([ROLE.MANAGER, ROLE.ADMIN].includes(rid), "/sla/overdue"),
      call([ROLE.AGENT, ROLE.MANAGER, ROLE.ADMIN].includes(rid), "/technicians"),
      call(rid !== ROLE.EMPLOYEE, "/escalations"),
    ]).then(([inc, sla, tech, esc]) => {
      if (!alive) return;
      if (inc.status === "rejected") return setError(inc.reason.message);
      const val = (r, key) => (r.status === "fulfilled" && r.value ? r.value[key] : null);
      setData({
        incidents: inc.value.incidents || [],
        overdue: val(sla, "overdue_incidents"),
        technicians: val(tech, "technicians"),
        escalations: val(esc, "escalations"),
      });
    });
    return () => { alive = false; };
  }, [rid]);

  if (error) return <ErrorNote>{error}</ErrorNote>;
  if (!data) return <Spinner />;

  const { incidents, overdue, technicians, escalations } = data;
  const open = incidents.filter((t) => isOpen(t.status_name));
  const resolved = incidents.length - open.length;
  const urgent = open.filter((t) => ["critical", "urgent", "high"].includes(t.priority_name?.toLowerCase()));
  const pendingEsc = escalations ? escalations.filter((e) => e.status !== "Resolved").length : null;

  const kpis = [
    { label: rid === ROLE.EMPLOYEE ? "My open tickets" : "Open tickets", value: open.length },
    { label: "High priority open", value: urgent.length, alert: urgent.length > 0 },
    { label: "Resolved", value: resolved },
    overdue && { label: "Past SLA deadline", value: overdue.length, alert: overdue.length > 0 },
    pendingEsc !== null && { label: "Pending escalations", value: pendingEsc },
  ].filter(Boolean);

  const byStatus = countBy(incidents, (t) => t.status_name);
  const byPriority = countBy(open, (t) => t.priority_name);
  const maxPri = Math.max(1, ...byPriority.map(([, n]) => n));
  const maxLate = overdue?.length ? Math.max(...overdue.map((o) => hoursSince(o.resolution_due_at))) : 1;
  const techCounts = technicians ? countBy(technicians, (t) => t.availability_status) : null;
  const hour = new Date().getHours();
  const greeting = hour < 12 ? "Good morning" : hour < 18 ? "Good afternoon" : "Good evening";

  return (
    <>
      <PageHead
        title={`${greeting}, ${user.name.split(" ")[0]}`}
        sub={open.length ? `${open.length} ticket${open.length === 1 ? "" : "s"} need${open.length === 1 ? "s" : ""} attention.` : "Nothing is waiting on you."}
      >
        <Link to="/tickets?new=1" className="btn primary">New ticket</Link>
      </PageHead>

      <div className="kpis">
        {kpis.map((k) => (
          <div key={k.label} className={`kpi ${k.alert ? "alert" : ""}`}>
            <span className="muted small">{k.label}</span>
            <b>{k.value}</b>
          </div>
        ))}
      </div>

      <div className="grid cols-2" style={{ marginBottom: 18 }}>
        <section className="panel">
          <div className="panel-head"><h2>Tickets raised, last 14 days</h2></div>
          <div className="panel-body"><DailyBars incidents={incidents} /></div>
        </section>

        <section className="panel">
          <div className="panel-head"><h2>Where tickets stand</h2><span className="muted small">{incidents.length} total</span></div>
          <div className="panel-body">
            {incidents.length === 0 ? <Empty>No tickets yet.</Empty> : (
              <>
                <div className="stack" role="img" aria-label="Tickets by status">
                  {byStatus.map(([s, n]) => (
                    <div key={s} title={`${s}: ${n}`} style={{ width: `${(n / incidents.length) * 100}%`, background: colorFor(STATUS_COLOR, s) }} />
                  ))}
                </div>
                <div className="legend">
                  {byStatus.map(([s, n]) => (
                    <span key={s}><i className="dot" style={{ background: colorFor(STATUS_COLOR, s) }} />{s} <b>{n}</b></span>
                  ))}
                </div>
                <h2 style={{ margin: "24px 0 12px", fontSize: 14 }}>Open by priority</h2>
                {byPriority.length === 0 ? <p className="muted small">No open tickets.</p> : byPriority.map(([p, n]) => (
                  <div className="bar-row" key={p}>
                    <span>{p}</span>
                    <div className="bar-track"><div className="bar-fill" style={{ width: `${(n / maxPri) * 100}%`, background: colorFor(PRIORITY_COLOR, p) }} /></div>
                    <b>{n}</b>
                  </div>
                ))}
              </>
            )}
          </div>
        </section>
      </div>

      <div className="grid cols-2">
        {overdue ? (
          <section className="panel">
            <div className="panel-head"><h2>Past SLA deadline</h2><Link to="/sla" className="small">All SLA records</Link></div>
            {overdue.length === 0 ? <Empty>No ticket has missed its deadline.</Empty> : overdue.slice(0, 7).map((o) => {
              const late = hoursSince(o.resolution_due_at);
              return (
                <Link to={`/tickets/${o.incident_id}`} className="ledger-row" key={o.incident_id}>
                  <span className="ticket-no">{o.ticket_number}</span>
                  <div style={{ minWidth: 0 }}>
                    <div className="ledger-title">{o.subject}</div>
                    <div className="ledger-bar" style={{ width: `${Math.max(6, (late / maxLate) * 100)}%` }} />
                  </div>
                  <span className="ledger-time">{duration(late)} late</span>
                </Link>
              );
            })}
          </section>
        ) : (
          <section className="panel">
            <div className="panel-head"><h2>Needs attention</h2></div>
            {urgent.length === 0 ? <Empty>No high priority tickets are open.</Empty> : urgent.slice(0, 6).map((t) => (
              <Link to={`/tickets/${t.incident_id}`} className="ledger-row" key={t.incident_id} style={{ gridTemplateColumns: "110px 1fr auto" }}>
                <span className="ticket-no">{t.ticket_number}</span>
                <span className="ledger-title">{t.subject}</span>
                <PriorityBadge value={t.priority_name} />
              </Link>
            ))}
          </section>
        )}

        <section className="panel">
          <div className="panel-head">
            <h2>{technicians ? "Technician availability" : "Latest tickets"}</h2>
            {!technicians && <Link to="/tickets" className="small">View all</Link>}
          </div>
          {technicians ? (
            <div className="panel-body">
              <div className="legend" style={{ marginTop: 0, marginBottom: 14 }}>
                {techCounts.map(([s, n]) => <span key={s}><b>{n}</b> {s.toLowerCase()}</span>)}
              </div>
              {technicians.slice(0, 6).map((t) => (
                <div key={t.technician_id} style={{ display: "flex", justifyContent: "space-between", padding: "8px 0", borderTop: "1px solid #edf1f2" }}>
                  <span>{t.technician_name}<br /><span className="muted small">{t.specialization || "General"}</span></span>
                  <StatusBadge value={t.availability_status} />
                </div>
              ))}
            </div>
          ) : incidents.length === 0 ? <Empty>No tickets yet.</Empty> : incidents.slice(0, 6).map((t) => (
            <Link to={`/tickets/${t.incident_id}`} className="ledger-row" key={t.incident_id} style={{ gridTemplateColumns: "1fr auto" }}>
              <div style={{ minWidth: 0 }}>
                <div className="ledger-title">{t.subject}</div>
                <span className="muted small">{t.ticket_number} · {fmtDate(t.created_at)}</span>
              </div>
              <StatusBadge value={t.status_name} />
            </Link>
          ))}
        </section>
      </div>
    </>
  );
}
