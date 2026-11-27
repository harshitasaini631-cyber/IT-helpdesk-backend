const BASE = import.meta.env.VITE_API_URL || "http://localhost:5000/api";

export const getToken = () => localStorage.getItem("hd_token");

export async function api(path, { method = "GET", body } = {}) {
  const headers = { "Content-Type": "application/json" };
  const token = getToken();
  if (token) headers.Authorization = `Bearer ${token}`;

  let res;
  try {
    res = await fetch(`${BASE}${path}`, {
      method,
      headers,
      body: body ? JSON.stringify(body) : undefined,
    });
  } catch {
    throw new Error("Can't reach the server. Check that the backend is running.");
  }

  const data = await res.json().catch(() => ({}));

  if (res.status === 401 && token) {
    // Token expired (the backend issues 1-hour tokens): force a fresh login
    localStorage.removeItem("hd_token");
    localStorage.removeItem("hd_user");
    window.location.assign("/login");
  }
  if (!res.ok) throw new Error(data.message || `Request failed (${res.status})`);
  return data;
}
