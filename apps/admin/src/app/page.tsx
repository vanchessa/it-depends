const apiBase =
  process.env.NEXT_PUBLIC_API_BASE_URL ?? "(set NEXT_PUBLIC_API_BASE_URL)";

export default function AdminHomePage() {
  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", maxWidth: 720 }}>
      <p style={{ color: "#666", marginBottom: "0.5rem" }}>Admin · Vercel</p>
      <h1 style={{ marginTop: 0 }}>It Depends Admin</h1>
      <p>
        Заглушка веб-адмінки. Далі: редактори топіків / дилем / практик через Nest
        API.
      </p>
      <ul>
        <li>Топіки</li>
        <li>Дилеми</li>
        <li>Практики</li>
        <li>Terms / Privacy версії</li>
      </ul>
      <p style={{ fontSize: "0.875rem", color: "#888" }}>
        API base: <code>{apiBase}</code>
      </p>
    </main>
  );
}
