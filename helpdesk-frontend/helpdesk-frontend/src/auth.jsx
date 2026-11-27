import { createContext, useContext, useState } from "react";
import { api } from "./api";

const AuthContext = createContext(null);
export const useAuth = () => useContext(AuthContext);

export function AuthProvider({ children }) {
  const [user, setUser] = useState(() => {
    try { return JSON.parse(localStorage.getItem("hd_user")); } catch { return null; }
  });

  const login = async (email, password) => {
    const data = await api("/auth/login", { method: "POST", body: { email, password } });
    localStorage.setItem("hd_token", data.token);
    localStorage.setItem("hd_user", JSON.stringify(data.user));
    setUser(data.user);
  };

  const register = (payload) => api("/auth/register", { method: "POST", body: payload });

  const logout = () => {
    localStorage.removeItem("hd_token");
    localStorage.removeItem("hd_user");
    setUser(null);
  };

  return (
    <AuthContext.Provider value={{ user, login, register, logout }}>
      {children}
    </AuthContext.Provider>
  );
}
