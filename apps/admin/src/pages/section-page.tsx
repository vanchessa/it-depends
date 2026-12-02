import { sections } from "@/sections";
import { ContentList } from "@/pages/content-list";

const contentResources = ["topics", "dilemmas", "practices"] as const;

export function SectionPage({ name }: { name: string }) {
  if (contentResources.includes(name as (typeof contentResources)[number])) {
    return (
      <ContentList resource={name as (typeof contentResources)[number]} />
    );
  }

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
