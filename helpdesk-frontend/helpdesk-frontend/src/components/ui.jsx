import { useEffect } from "react";

const STATUS_TONE = { open: "accent", new: "accent", assigned: "accent", "in progress": "warn", "on hold": "warn", pending: "warn", resolved: "ok", closed: "", active: "ok", available: "ok", busy: "warn", inactive: "" };
const PRIORITY_TONE = { critical: "crit", urgent: "crit", high: "warn", medium: "accent", low: "" };

export const statusTone = (s) => STATUS_TONE[String(s || "").toLowerCase()] ?? "";
export const priorityTone = (p) => PRIORITY_TONE[String(p || "").toLowerCase()] ?? "";

export function Badge({ tone = "", children }) {
  return <span className={`badge ${tone}`}>{children}</span>;
}
export const StatusBadge = ({ value }) => <Badge tone={statusTone(value)}>{value}</Badge>;
export const PriorityBadge = ({ value }) => <Badge tone={priorityTone(value)}>{value}</Badge>;

export const Spinner = () => <div className="spinner" role="status" aria-label="Loading" />;
export const ErrorNote = ({ children }) => (children ? <div className="note error" role="alert">{children}</div> : null);
export const OkNote = ({ children }) => (children ? <div className="note ok">{children}</div> : null);
export const Empty = ({ children }) => <div className="empty">{children}</div>;

export function PageHead({ title, sub, children }) {
  return (
    <div className="page-head">
      <div>
        <h1>{title}</h1>
        {sub && <p className="muted" style={{ marginTop: 4 }}>{sub}</p>}
      </div>
      <div>{children}</div>
    </div>
  );
}

export function Field({ label, children }) {
  return (
    <div className="field">
      <label>{label}</label>
      {children}
    </div>
  );
}

export function Modal({ title, onClose, children }) {
  useEffect(() => {
    const onKey = (e) => e.key === "Escape" && onClose();
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [onClose]);

  return (
    <div className="overlay" onMouseDown={(e) => e.target === e.currentTarget && onClose()}>
      <div className="modal" role="dialog" aria-modal="true" aria-label={title}>
        <div className="modal-head">
          <h2>{title}</h2>
          <button className="x" onClick={onClose} aria-label="Close">×</button>
        </div>
        <div className="modal-body">{children}</div>
      </div>
    </div>
  );
}
