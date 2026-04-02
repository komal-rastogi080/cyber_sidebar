import { useState } from "react";

function Login() {
  const [email, setEmail] = useState("");

  const handleLogin = () => {
    localStorage.setItem("user", email);
    alert("Logged in");
    window.location.href = "/";
  };

  return (
    <div>
      <h2>Login</h2>
      <input onChange={(e) => setEmail(e.target.value)} placeholder="Email" />
      <button onClick={handleLogin}>Login</button>
    </div>
  );
}

export default Login;