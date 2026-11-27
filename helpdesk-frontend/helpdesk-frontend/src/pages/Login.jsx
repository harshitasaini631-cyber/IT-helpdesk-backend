import { useState } from "react";
import { useAuth } from "../auth";
import { useLookups } from "../useLookups";
import { ErrorNote, OkNote, Field } from "../components/ui";

export default function Login() {
  const { login, register } = useAuth();
  const { lookups } = useLookups();
  const [mode, setMode] = useState("login");
  const [form, setForm] = useState({ name: "", email: "", phone: "", department_id: "", password: "" });
  const [error, setError] = useState("");
  const [info, setInfo] = useState("");
  const [busy, setBusy] = useState(false);

  const set = (k) => (e) => setForm({ ...form, [k]: e.target.value });

  async function submit(e) {
    e.preventDefault();
    setError(""); setInfo(""); setBusy(true);
    try {
      if (mode === "login") {
        await login(form.email, form.password);
      } else {
        await register({ ...form, department_id: form.department_id || null });
        setInfo("Account created. Sign in with your new password.");
        setMode("login");
        setForm({ ...form, password: "" });
      }
    } catch (err) {
      setError(err.message);
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="auth">
      <section className="auth-art">
        <div className="brand"><span className="brand-mark">IT</span> Helpdesk</div>
        <div>
          <h1>Report a problem. Track it until it's fixed.</h1>
          <p>Raise tickets, follow their progress and see exactly when your issue is expected to be resolved.</p>
        </div>
        <span className="small" style={{ color: "var(--ink-text)" }}>Need urgent help? Contact your IT desk directly.</span>
      </section>
      <section className="auth-form">
        <form onSubmit={submit}>
          <h2>{mode === "login" ? "Sign in" : "Create your account"}</h2>
          <p className="muted" style={{ marginBottom: 22 }}>
            {mode === "login" ? "Use your work email." : "New accounts are created as employees."}
          </p>
          <OkNote>{info}</OkNote>
          <ErrorNote>{error}</ErrorNote>

          {mode === "register" && (
            <>
              <Field label="Full name"><input value={form.name} onChange={set("name")} required /></Field>
              <Field label="Phone (optional)"><input value={form.phone} onChange={set("phone")} /></Field>
              {lookups?.departments?.length > 0 && (
                <Field label="Department">
                  <select value={form.department_id} onChange={set("department_id")}>
                    <option value="">Select a department</option>
                    {lookups.departments.map((d) => (
                      <option key={d.department_id} value={d.department_id}>{d.department_name}</option>
                    ))}
                  </select>
                </Field>
              )}
            </>
          )}
          <Field label="Email"><input type="email" value={form.email} onChange={set("email")} required autoComplete="email" /></Field>
          <Field label="Password">
            <input type="password" value={form.password} onChange={set("password")} required minLength={mode === "register" ? 8 : undefined}
              autoComplete={mode === "login" ? "current-password" : "new-password"} />
            {mode === "register" && <span className="small muted">At least 8 characters.</span>}
          </Field>

          <button className="btn primary" style={{ width: "100%" }} disabled={busy}>
            {busy ? "Please wait…" : mode === "login" ? "Sign in" : "Create account"}
          </button>
          <p className="small muted" style={{ marginTop: 16, textAlign: "center" }}>
            {mode === "login" ? "No account yet? " : "Already registered? "}
            <a href="#" onClick={(e) => { e.preventDefault(); setError(""); setMode(mode === "login" ? "register" : "login"); }}>
              {mode === "login" ? "Create one" : "Sign in"}
            </a>
          </p>
        </form>
      </section>
    </div>
  );
}
