import { useCallback, useEffect, useState } from "react";
import { useNavigate, useSearchParams } from "react-router-dom";
import { api } from "../api";
import { useLookups } from "../useLookups";
import { fmtDate } from "../constants";
import { PageHead, Spinner, ErrorNote, Empty, Modal, Field, StatusBadge, PriorityBadge } from "../components/ui";

function NewTicket({ onClose, onCreated }) {
  const { lookups, error: lookupError } = useLookups();
  const [form, setForm] = useState({ category_id: "", priority_id: "", subject: "", description: "" });
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const set = (k) => (e) => setForm({ ...form, [k]: e.target.value });

  async function submit(e) {
    e.preventDefault();
    setError(""); setBusy(true);
    try {
      await api("/incidents", { method: "POST", body: form });
      onCreated();
    } catch (err) {
      setError(err.message); setBusy(false);
    }
  }

  return (
    <Modal title="New ticket" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error || lookupError}</ErrorNote>
        <Field label="What do you need help with?">
          <input value={form.subject} onChange={set("subject")} placeholder="e.g. Can't connect to the office VPN" required />
        </Field>
        <Field label="Category">
          <select value={form.category_id} onChange={set("category_id")} required>
            <option value="">Select a category</option>
            {lookups?.categories.map((c) => <option key={c.category_id} value={c.category_id}>{c.category_name}</option>)}
          </select>
        </Field>
        <Field label="Priority">
          <select value={form.priority_id} onChange={set("priority_id")} required>
            <option value="">Select a priority</option>
            {lookups?.priorities.map((p) => <option key={p.priority_id} value={p.priority_id}>{p.priority_name}</option>)}
          </select>
        </Field>
        <Field label="Details">
          <textarea value={form.description} onChange={set("description")} placeholder="What happened, and when did it start?" />
        </Field>
        <div className="modal-foot">
          <button type="button" className="btn" onClick={onClose}>Cancel</button>
          <button className="btn primary" disabled={busy || !lookups}>{busy ? "Creating…" : "Create ticket"}</button>
        </div>
      </form>
    </Modal>
  );
}

export default function Tickets() {
  const nav = useNavigate();
  const [params, setParams] = useSearchParams();
  const [tickets, setTickets] = useState(null);
  const [error, setError] = useState("");
  const [q, setQ] = useState("");
  const [status, setStatus] = useState("All");
  const showNew = params.get("new") === "1";

  const load = useCallback(() => {
    api("/incidents").then((d) => setTickets(d.incidents)).catch((e) => setError(e.message));
  }, []);
  useEffect(load, [load]);

  const closeNew = () => setParams({});
  if (error) return <ErrorNote>{error}</ErrorNote>;
  if (!tickets) return <Spinner />;

  const statuses = ["All", ...new Set(tickets.map((t) => t.status_name))];
  const rows = tickets.filter((t) =>
    (status === "All" || t.status_name === status) &&
    `${t.ticket_number} ${t.subject} ${t.reported_by}`.toLowerCase().includes(q.toLowerCase())
  );

  return (
    <>
      <PageHead title="Tickets" sub={`${tickets.length} in total`}>
        <button className="btn primary" onClick={() => setParams({ new: "1" })}>New ticket</button>
      </PageHead>
      <div className="panel">
        <div className="toolbar">
          <input placeholder="Search ticket, subject or requester" value={q} onChange={(e) => setQ(e.target.value)} aria-label="Search tickets" />
          <div className="chips">
            {statuses.map((s) => (
              <button key={s} className={`chip ${status === s ? "on" : ""}`} onClick={() => setStatus(s)}>{s}</button>
            ))}
          </div>
        </div>
        {rows.length === 0 ? <Empty>No tickets match. Try a different filter or raise a new ticket.</Empty> : (
          <div className="table-wrap">
            <table>
              <thead><tr><th>Ticket</th><th>Subject</th><th>Requester</th><th>Priority</th><th>Status</th><th>Raised</th></tr></thead>
              <tbody>
                {rows.map((t) => (
                  <tr key={t.incident_id} className="click" onClick={() => nav(`/tickets/${t.incident_id}`)}>
                    <td className="ticket-no">{t.ticket_number}</td>
                    <td>{t.subject}</td>
                    <td>{t.reported_by}</td>
                    <td><PriorityBadge value={t.priority_name} /></td>
                    <td><StatusBadge value={t.status_name} /></td>
                    <td className="muted">{fmtDate(t.created_at)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
      {showNew && <NewTicket onClose={closeNew} onCreated={() => { closeNew(); load(); }} />}
    </>
  );
}
