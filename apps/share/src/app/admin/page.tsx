export default function AdminHomePage() {
  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", maxWidth: 720 }}>
      <p style={{ color: "#666", marginBottom: "0.5rem" }}>Admin · staging</p>
      <h1 style={{ marginTop: 0 }}>Адмінка</h1>
      <p>
        Заглушка веб-адмінки в тому ж Next-аппі (<code>apps/share</code>).
        Редактори топіків / дилем / практик — у наступних фічах.
      </p>
      <ul>
        <li>Топіки</li>
        <li>Дилеми</li>
        <li>Практики</li>
        <li>Terms / Privacy версії</li>
      </ul>
    </main>
  );
}
