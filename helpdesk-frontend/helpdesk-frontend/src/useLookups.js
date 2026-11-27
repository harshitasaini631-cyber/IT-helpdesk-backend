import { useEffect, useState } from "react";
import { api } from "./api";

let cache = null;

// Priorities, categories, statuses, departments (from backend-additions/lookup.routes.js)
export function useLookups() {
  const [data, setData] = useState(cache);
  const [error, setError] = useState("");

  useEffect(() => {
    if (cache) return;
    api("/lookups")
      .then((d) => { cache = d; setData(d); })
      .catch(() => setError("Dropdown options are unavailable. Add the /api/lookups route (README, step 2)."));
  }, []);

  return { lookups: data, error };
}
