// Matches the role_id values used in your backend middleware
export const ROLE = { EMPLOYEE: 1, AGENT: 2, TECH: 3, MANAGER: 4, ADMIN: 5 };

export const isOpen = (status) => !["Resolved", "Closed"].includes(status);

export const fmtDate = (d) =>
  d ? new Date(d).toLocaleString(undefined, { day: "numeric", month: "short", hour: "2-digit", minute: "2-digit" }) : "—";

export const fmtDay = (d) =>
  d ? new Date(d).toLocaleDateString(undefined, { day: "numeric", month: "short", year: "numeric" }) : "—";

export const hoursSince = (d) => (Date.now() - new Date(d).getTime()) / 36e5;

export function duration(hours) {
  const h = Math.abs(hours);
  if (h < 1) return `${Math.max(1, Math.round(h * 60))} min`;
  if (h < 48) return `${Math.round(h)} h`;
  return `${Math.round(h / 24)} days`;
}
