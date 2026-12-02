import { sections } from "@/sections";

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
