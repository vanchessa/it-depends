const adminUrl =
  process.env.NEXT_PUBLIC_ADMIN_URL ?? "https://it-depends-admin.vercel.app";

export default function AdminRedirectStubPage() {
  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", maxWidth: 640 }}>
      <p style={{ color: "#666", marginBottom: "0.5rem" }}>Share · admin</p>
      <h1 style={{ marginTop: 0 }}>Адмінка переїхала на Vercel</h1>
      <p>
        UI адмінки живе в <code>apps/admin</code> (окремий Vercel project). Тут
        лише покажчик.
      </p>
      <p>
        <a href={adminUrl}>{adminUrl}</a>
      </p>
    </main>
  );
}
