import { sections } from "@/sections";

export function HomePage() {
  return (
    <div className="flex max-w-2xl flex-col gap-3">
      <h1 className="text-2xl font-semibold tracking-tight">Admin</h1>
      <p className="text-muted-foreground">
        Refine, Vite, and shadcn shell. The menu sections have no data yet:
        content will come from the Nest API, not from Supabase directly.
      </p>
      <p className="text-sm text-muted-foreground">
        Email sign-in with 2FA is not connected yet. API:{" "}
        <code>{import.meta.env.VITE_API_BASE_URL || "not set"}</code>
      </p>
    </div>
  );
}

export function SectionPage({ name }: { name: string }) {
  const section = sections.find((item) => item.name === name);

  return (
    <div className="flex max-w-2xl flex-col gap-3">
      <h1 className="text-2xl font-semibold tracking-tight">
        {section?.label ?? name}
      </h1>
      <p className="text-muted-foreground">{section?.note}</p>
    </div>
  );
}
