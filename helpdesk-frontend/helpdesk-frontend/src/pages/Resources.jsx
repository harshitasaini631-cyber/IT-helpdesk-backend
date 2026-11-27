import { useCallback, useEffect, useState } from "react";
import { api } from "../api";
import { useAuth } from "../auth";
import { fmtDate, fmtDay } from "../constants";
import { Badge, PageHead, Spinner, ErrorNote, Empty, Modal, Field, StatusBadge, PriorityBadge } from "../components/ui";

// One generic list page that powers every secondary screen.
function Resource({ title, sub, endpoint, listKey, columns, createRoles = [], fields = [], createLabel = "Add" }) {
  const { user } = useAuth();
  const [rows, setRows] = useState(null);
  const [error, setError] = useState("");
  const [q, setQ] = useState("");
  const [creating, setCreating] = useState(false);

  const load = useCallback(() => {
    api(endpoint).then((d) => setRows(d[listKey] || [])).catch((e) => setError(e.message));
  }, [endpoint, listKey]);
  useEffect(load, [load]);

  if (error) return <ErrorNote>{error}</ErrorNote>;
  if (!rows) return <Spinner />;

  const shown = rows.filter((r) => JSON.stringify(r).toLowerCase().includes(q.toLowerCase()));
  const canCreate = createRoles.includes(user.role_id);

  return (
    <>
      <PageHead title={title} sub={sub || `${rows.length} record${rows.length === 1 ? "" : "s"}`}>
        {canCreate && <button className="btn primary" onClick={() => setCreating(true)}>{createLabel}</button>}
      </PageHead>
      <div className="panel">
        <div className="toolbar"><input placeholder="Search" value={q} onChange={(e) => setQ(e.target.value)} aria-label="Search" /></div>
        {shown.length === 0 ? <Empty>Nothing to show here yet.</Empty> : (
          <div className="table-wrap">
            <table>
              <thead><tr>{columns.map((c) => <th key={c.label}>{c.label}</th>)}</tr></thead>
              <tbody>
                {shown.map((r, i) => (
                  <tr key={i}>{columns.map((c) => <td key={c.label}>{c.render ? c.render(r) : r[c.key] ?? "—"}</td>)}</tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
      {creating && <CreateDialog title={createLabel} endpoint={endpoint} fields={fields} onClose={() => setCreating(false)} onCreated={() => { setCreating(false); load(); }} />}
    </>
  );
}

function CreateDialog({ title, endpoint, fields, onClose, onCreated }) {
  const [f, setF] = useState({});
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  async function submit(e) {
    e.preventDefault(); setError(""); setBusy(true);
    try { await api(endpoint, { method: "POST", body: f }); onCreated(); }
    catch (err) { setError(err.message); setBusy(false); }
  }
  return (
    <Modal title={title} onClose={onClose}>
      <form onSubmit={submit}>
        <ErrorNote>{error}</ErrorNote>
        {fields.map((x) => (
          <Field key={x.name} label={x.label}>
            {x.type === "textarea"
              ? <textarea value={f[x.name] || ""} onChange={(e) => setF({ ...f, [x.name]: e.target.value })} required={x.required} />
              : <input type={x.type || "text"} value={f[x.name] || ""} onChange={(e) => setF({ ...f, [x.name]: e.target.value })} required={x.required} />}
          </Field>
        ))}
        <div className="modal-foot">
          <button type="button" className="btn" onClick={onClose}>Cancel</button>
          <button className="btn primary" disabled={busy}>{busy ? "Saving…" : "Save"}</button>
        </div>
      </form>
    </Modal>
  );
}

const yesNo = (v) => (v ? <Badge tone="crit">Breached</Badge> : <Badge tone="ok">On track</Badge>);

export const Assets = () => (
  <Resource title="Assets" endpoint="/assets" listKey="assets" createRoles={[4, 5]} createLabel="Add asset"
    columns={[
      { label: "Tag", key: "asset_tag" }, { label: "Name", key: "asset_name" }, { label: "Type", key: "asset_type" },
      { label: "Assigned to", render: (r) => r.assigned_user_name || "—" }, { label: "Department", render: (r) => r.department_name || "—" },
      { label: "Status", render: (r) => <StatusBadge value={r.asset_status} /> },
    ]}
    fields={[
      { name: "asset_tag", label: "Asset tag", required: true }, { name: "asset_name", label: "Name", required: true },
      { name: "asset_type", label: "Type", required: true }, { name: "serial_number", label: "Serial number" },
      { name: "purchase_date", label: "Purchase date", type: "date" }, { name: "asset_status", label: "Status", required: true },
    ]} />
);

export const Problems = () => (
  <Resource title="Problems" sub="Recurring issues and their root causes" endpoint="/problems" listKey="problems" createRoles={[2, 4, 5]} createLabel="Add problem"
    columns={[
      { label: "Title", key: "problem_title" }, { label: "Root cause", render: (r) => r.root_cause || "Under investigation" },
      { label: "Status", render: (r) => <StatusBadge value={r.problem_status} /> }, { label: "Logged", render: (r) => fmtDay(r.created_at) },
    ]}
    fields={[
      { name: "problem_title", label: "Title", required: true }, { name: "description", label: "Description", type: "textarea" },
      { name: "root_cause", label: "Root cause", type: "textarea" },
    ]} />
);

export const Services = () => (
  <Resource title="Services" endpoint="/services" listKey="services" createRoles={[4, 5]} createLabel="Add service"
    columns={[
      { label: "Service", key: "service_name" }, { label: "Description", render: (r) => r.description || "—" },
      { label: "Team", render: (r) => r.team_name || "—" }, { label: "Status", render: (r) => r.service_status ? <StatusBadge value={r.service_status} /> : "—" },
    ]}
    fields={[
      { name: "service_name", label: "Service name", required: true }, { name: "description", label: "Description", type: "textarea" },
      { name: "service_status", label: "Status" },
    ]} />
);

export const Escalations = () => (
  <Resource title="Escalations" endpoint="/escalations" listKey="escalations"
    columns={[
      { label: "Ticket", render: (r) => <span className="ticket-no">{r.ticket_number}</span> }, { label: "Level", render: (r) => `Level ${r.escalation_level}` },
      { label: "Reason", key: "reason" }, { label: "Raised by", key: "escalated_by_name" },
      { label: "Status", render: (r) => <StatusBadge value={r.status} /> }, { label: "When", render: (r) => fmtDate(r.escalated_at) },
    ]} />
);

export const SlaTracking = () => (
  <Resource title="SLA tracking" sub="Response and resolution deadlines per ticket" endpoint="/sla" listKey="sla_records"
    columns={[
      { label: "Ticket", render: (r) => <span className="ticket-no">{r.ticket_number}</span> }, { label: "Subject", key: "subject" },
      { label: "Priority", render: (r) => <PriorityBadge value={r.priority_name} /> }, { label: "Plan", key: "sla_name" },
      { label: "Resolve by", render: (r) => fmtDate(r.resolution_due_at) },
      { label: "Response", render: (r) => yesNo(r.response_breached) }, { label: "Resolution", render: (r) => yesNo(r.resolution_breached) },
    ]} />
);

export const Technicians = () => (
  <Resource title="Technicians" endpoint="/technicians" listKey="technicians"
    columns={[
      { label: "Name", key: "technician_name" }, { label: "Email", key: "email" },
      { label: "Specialization", render: (r) => r.specialization || "—" }, { label: "Team", render: (r) => r.team_name || "—" },
      { label: "Availability", render: (r) => <StatusBadge value={r.availability_status} /> },
    ]} />
);
