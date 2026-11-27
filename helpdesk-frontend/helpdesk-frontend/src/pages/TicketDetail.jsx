import { useCallback, useEffect, useState } from "react";
import { Link, useParams } from "react-router-dom";
import { api } from "../api";
import { useAuth } from "../auth";
import { useLookups } from "../useLookups";
import { ROLE, isOpen, fmtDate } from "../constants";
import { PageHead, Spinner, ErrorNote, OkNote, Empty, Modal, Field, StatusBadge, PriorityBadge } from "../components/ui";

export default function TicketDetail() {
  const { id } = useParams();
  const { user } = useAuth();
  const rid = user.role_id;
  const { lookups } = useLookups();

  const [t, setT] = useState(null);
  const [history, setHistory] = useState([]);
  const [activity, setActivity] = useState([]);
  const [techs, setTechs] = useState([]);
  const [error, setError] = useState("");
  const [flash, setFlash] = useState("");
  const [dialog, setDialog] = useState(null); // "assign" | "resolve" | "escalate" | "edit" | "feedback"

  const staff = [ROLE.AGENT, ROLE.MANAGER, ROLE.ADMIN].includes(rid);
  const canResolve = rid !== ROLE.EMPLOYEE;

  const load = useCallback(async () => {
    try {
      const d = await api(`/incidents/${id}`);
      setT(d.incident);
      api(`/incidents/${id}/history`).then((h) => setHistory(h.history)).catch(() => {});
      api(`/activities/incident/${id}`).then((a) => setActivity(a.activities)).catch(() => {});
    } catch (e) { setError(e.message); }
  }, [id]);

  useEffect(() => { load(); }, [load]);
  useEffect(() => {
    if (staff) api("/technicians").then((d) => setTechs(d.technicians)).catch(() => {});
  }, [staff]);

  // Writes a human-readable entry to the MongoDB activity feed (best effort)
  const logActivity = (activity_type, description) =>
    api("/activities", {
      method: "POST",
      body: { incident_id: t.incident_id, ticket_number: t.ticket_number, activity_type, performed_by: user.name, description },
    }).catch(() => {});

  async function done(message, type, desc) {
    setDialog(null);
    setFlash(message);
    if (type) await logActivity(type, desc);
    load();
  }

  if (error) return <ErrorNote>{error}</ErrorNote>;
  if (!t) return <Spinner />;

  const assigned = techs.find((x) => x.technician_id === t.assigned_technician_id);
  const closed = !isOpen(t.status_name);

  return (
    <>
      <p className="small" style={{ marginBottom: 10 }}><Link to="/tickets">← All tickets</Link></p>
      <PageHead title={t.subject} sub={t.ticket_number}>
        <StatusBadge value={t.status_name} />
      </PageHead>
      <OkNote>{flash}</OkNote>

      <div className="grid cols-detail">
        <div className="grid">
          <section className="panel">
            <div className="panel-head"><h2>Description</h2></div>
            <div className="panel-body" style={{ whiteSpace: "pre-wrap" }}>
              {t.description || <span className="muted">No description was provided.</span>}
            </div>
          </section>

          <section className="panel">
            <div className="panel-head"><h2>Status history</h2></div>
            <div className="panel-body">
              {history.length === 0 ? <Empty>No status changes recorded yet.</Empty> : (
                <ul className="timeline">
                  {history.map((h) => (
                    <li key={h.history_id}>
                      <b>{h.old_status ? `${h.old_status} → ${h.new_status}` : h.new_status}</b>
                      {h.new_technician && h.new_technician !== h.old_technician && <span> · assigned to {h.new_technician}</span>}
                      <div className="muted small">{h.changed_by} · {fmtDate(h.changed_at)}</div>
                      {h.remarks && <div className="small">{h.remarks}</div>}
                    </li>
                  ))}
                </ul>
              )}
            </div>
          </section>

          <section className="panel">
            <div className="panel-head"><h2>Activity</h2></div>
            <div className="panel-body">
              {activity.length === 0 ? <Empty>No activity logged yet.</Empty> : (
                <ul className="timeline">
                  {activity.map((a) => (
                    <li key={a._id}>
                      {a.description}
                      <div className="muted small">{a.performed_by} · {fmtDate(a.created_at)}</div>
                    </li>
                  ))}
                </ul>
              )}
            </div>
          </section>
        </div>

        <div className="grid">
          <section className="panel">
            <div className="panel-body">
              <dl className="meta-list">
                <dt>Priority</dt><dd><PriorityBadge value={t.priority_name} /></dd>
                <dt>Category</dt><dd>{t.category_name}</dd>
                <dt>Requester</dt><dd>{t.reported_by}</dd>
                <dt>Technician</dt><dd>{assigned?.technician_name || (t.assigned_technician_id ? `#${t.assigned_technician_id}` : "Not assigned")}</dd>
                <dt>Raised</dt><dd>{fmtDate(t.created_at)}</dd>
                <dt>Updated</dt><dd>{fmtDate(t.updated_at)}</dd>
              </dl>
            </div>
          </section>

          <section className="panel">
            <div className="panel-head"><h2>Actions</h2></div>
            <div className="panel-body actions">
              {!closed && <button className="btn" onClick={() => setDialog("edit")}>Edit ticket</button>}
              {staff && !closed && <button className="btn" onClick={() => setDialog("assign")}>{t.assigned_technician_id ? "Reassign technician" : "Assign technician"}</button>}
              {canResolve && !closed && <button className="btn primary" onClick={() => setDialog("resolve")}>Resolve ticket</button>}
              {staff && <button className="btn" onClick={() => setDialog("escalate")}>Escalate</button>}
              {rid === ROLE.EMPLOYEE && closed && <button className="btn primary" onClick={() => setDialog("feedback")}>Rate the support</button>}
              {closed && rid !== ROLE.EMPLOYEE && !staff && <span className="muted small">This ticket is resolved.</span>}
            </div>
          </section>
        </div>
      </div>

      {dialog === "edit" && <EditDialog t={t} lookups={lookups} showWorkflow={rid !== ROLE.EMPLOYEE} onClose={() => setDialog(null)}
        onDone={() => done("Ticket updated.", "ticket_updated", `${user.name} updated the ticket details`)} />}
      {dialog === "assign" && <AssignDialog t={t} techs={techs} onClose={() => setDialog(null)}
        onDone={(name) => done("Technician assigned.", "technician_assigned", `${name} was assigned to this ticket`)} />}
      {dialog === "resolve" && <ResolveDialog t={t} onClose={() => setDialog(null)}
        onDone={() => done("Ticket resolved.", "ticket_resolved", `${user.name} resolved the ticket`)} />}
      {dialog === "escalate" && <EscalateDialog t={t} onClose={() => setDialog(null)}
        onDone={(lvl) => done("Escalation raised.", "ticket_escalated", `Escalated to level ${lvl}`)} />}
      {dialog === "feedback" && <FeedbackDialog t={t} onClose={() => setDialog(null)}
        onDone={() => done("Thanks for your feedback.")} />}
    </>
  );
}

function useSubmit(fn, onDone) {
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const submit = async (e) => {
    e.preventDefault();
    setError(""); setBusy(true);
    try { await fn(); } catch (err) { setError(err.message); setBusy(false); return; }
    onDone();
  };
  return { error, busy, submit };
}

function Footer({ onClose, busy, label }) {
  return (
    <div className="modal-foot">
      <button type="button" className="btn" onClick={onClose}>Cancel</button>
      <button className="btn primary" disabled={busy}>{busy ? "Saving…" : label}</button>
    </div>
  );
}

function EditDialog({ t, lookups, showWorkflow, onClose, onDone }) {
  const [f, setF] = useState({ subject: t.subject, description: t.description || "", priority_id: t.priority_id, status_id: t.status_id });
  const set = (k) => (e) => setF({ ...f, [k]: e.target.value });
  const { error, busy, submit } = useSubmit(() => api(`/incidents/${t.incident_id}`, { method: "PUT", body: f }), onDone);
  return (
    <Modal title="Edit ticket" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        <Field label="Subject"><input value={f.subject} onChange={set("subject")} required /></Field>
        <Field label="Details"><textarea value={f.description} onChange={set("description")} /></Field>
        {showWorkflow && lookups && (
          <>
            <Field label="Priority">
              <select value={f.priority_id} onChange={set("priority_id")}>
                {lookups.priorities.map((p) => <option key={p.priority_id} value={p.priority_id}>{p.priority_name}</option>)}
              </select>
            </Field>
            <Field label="Status">
              <select value={f.status_id} onChange={set("status_id")}>
                {lookups.statuses.map((s) => <option key={s.status_id} value={s.status_id}>{s.status_name}</option>)}
              </select>
            </Field>
          </>
        )}
        <Footer onClose={onClose} busy={busy} label="Save changes" />
      </form>
    </Modal>
  );
}

function AssignDialog({ t, techs, onClose, onDone }) {
  const available = techs.filter((x) => x.availability_status === "Available");
  const [techId, setTechId] = useState("");
  const { error, busy, submit } = useSubmit(
    () => api(`/incidents/${t.incident_id}/assign`, { method: "PATCH", body: { technician_id: Number(techId) } }),
    () => onDone(available.find((x) => String(x.technician_id) === String(techId))?.technician_name || "A technician")
  );
  return (
    <Modal title="Assign technician" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        {available.length === 0 ? <Empty>No technician is available right now.</Empty> : (
          <Field label="Available technicians">
            <select value={techId} onChange={(e) => setTechId(e.target.value)} required>
              <option value="">Select a technician</option>
              {available.map((x) => (
                <option key={x.technician_id} value={x.technician_id}>
                  {x.technician_name}{x.specialization ? ` — ${x.specialization}` : ""}
                </option>
              ))}
            </select>
          </Field>
        )}
        <Footer onClose={onClose} busy={busy || available.length === 0} label="Assign" />
      </form>
    </Modal>
  );
}

function ResolveDialog({ t, onClose, onDone }) {
  const [text, setText] = useState("");
  const { error, busy, submit } = useSubmit(
    () => api(`/incidents/${t.incident_id}/resolve`, { method: "POST", body: { resolution_details: text } }), onDone);
  return (
    <Modal title="Resolve ticket" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        <Field label="What fixed the problem?">
          <textarea value={text} onChange={(e) => setText(e.target.value)} required />
          <span className="small muted">A technician must be assigned before a ticket can be resolved.</span>
        </Field>
        <Footer onClose={onClose} busy={busy} label="Resolve ticket" />
      </form>
    </Modal>
  );
}

function EscalateDialog({ t, onClose, onDone }) {
  const [f, setF] = useState({ escalation_level: "1", reason: "" });
  const { error, busy, submit } = useSubmit(
    () => api("/escalations", { method: "POST", body: { incident_id: t.incident_id, ...f } }),
    () => onDone(f.escalation_level));
  return (
    <Modal title="Escalate ticket" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        <Field label="Escalation level">
          <select value={f.escalation_level} onChange={(e) => setF({ ...f, escalation_level: e.target.value })}>
            <option value="1">Level 1</option><option value="2">Level 2</option><option value="3">Level 3</option>
          </select>
        </Field>
        <Field label="Reason"><textarea value={f.reason} onChange={(e) => setF({ ...f, reason: e.target.value })} required /></Field>
        <Footer onClose={onClose} busy={busy} label="Escalate" />
      </form>
    </Modal>
  );
}

function FeedbackDialog({ t, onClose, onDone }) {
  const [f, setF] = useState({ rating: "5", comments: "" });
  const { error, busy, submit } = useSubmit(
    () => api("/feedback", { method: "POST", body: { incident_id: t.incident_id, ...f } }), onDone);
  return (
    <Modal title="Rate the support" onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        <Field label="Rating">
          <select value={f.rating} onChange={(e) => setF({ ...f, rating: e.target.value })}>
            {[5, 4, 3, 2, 1].map((n) => <option key={n} value={n}>{n} out of 5</option>)}
          </select>
        </Field>
        <Field label="Comments (optional)"><textarea value={f.comments} onChange={(e) => setF({ ...f, comments: e.target.value })} /></Field>
        <Footer onClose={onClose} busy={busy} label="Send feedback" />
      </form>
    </Modal>
  );
}
