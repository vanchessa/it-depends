type Props = {
  params: Promise<{ slug: string }>;
};

export default async function DilemmaSharePage({ params }: Props) {
  const { slug } = await params;

  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", maxWidth: 640 }}>
      <p style={{ color: "#666", marginBottom: "0.5rem" }}>Share · дилема</p>
      <h1 style={{ marginTop: 0 }}>/{slug}</h1>
      <p>
        Заглушка публічної сторінки дилеми. Контент підтягнеться з API після
        wiring staging.
      </p>
      <p style={{ fontSize: "0.875rem", color: "#888" }}>
        Формат URL (чернетка): <code>/d/[slug]</code>
      </p>
    </main>
  );
}
