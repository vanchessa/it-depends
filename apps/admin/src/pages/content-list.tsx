import { useEffect, useState } from "react";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { API_URL } from "@/providers/constants";
import { readToken } from "@/providers/session";

type ContentRow = {
  id: string;
  slug: string;
  status: string;
  titleUk: string | null;
  titleEn: string | null;
  topicSlug?: string;
};

const labels = {
  topics: "Topics",
  dilemmas: "Dilemmas",
  practices: "Practices",
} as const;

export function ContentList({
  resource,
}: {
  resource: keyof typeof labels;
}) {
  const [rows, setRows] = useState<ContentRow[] | null>(null);
  const [total, setTotal] = useState(0);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const token = readToken();
    const controller = new AbortController();
    setRows(null);
    setError(null);

    fetch(`${API_URL}/admin/${resource}?_start=0&_end=50`, {
      headers: token ? { Authorization: `Bearer ${token}` } : {},
      signal: controller.signal,
    })
      .then(async (response) => {
        if (!response.ok) {
          throw new Error(
            response.status === 401
              ? "Sign in again to load this list."
              : "The API could not load this list.",
          );
        }
        setTotal(Number(response.headers.get("x-total-count") ?? 0));
        return (await response.json()) as ContentRow[];
      })
      .then(setRows)
      .catch((reason: unknown) => {
        if (reason instanceof DOMException && reason.name === "AbortError") {
          return;
        }
        setError(
          reason instanceof Error
            ? reason.message
            : "The API could not load this list.",
        );
      });

    return () => controller.abort();
  }, [resource]);

  return (
    <div className="flex flex-col gap-4">
      <div className="flex flex-col gap-1">
        <h1 className="text-2xl font-semibold tracking-tight">
          {labels[resource]}
        </h1>
        <p className="text-sm text-muted-foreground">
          {rows ? `${total} in the database` : "Loading from the API"}
        </p>
      </div>
      {error ? <p className="text-sm text-destructive">{error}</p> : null}
      {rows && rows.length === 0 ? (
        <p className="text-sm text-muted-foreground">Nothing here yet.</p>
      ) : null}
      {rows && rows.length > 0 ? (
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>Ukrainian title</TableHead>
              <TableHead>English title</TableHead>
              <TableHead>Slug</TableHead>
              {resource === "topics" ? null : <TableHead>Topic</TableHead>}
              <TableHead>Status</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {rows.map((row) => (
              <TableRow key={row.id}>
                <TableCell>{row.titleUk || "—"}</TableCell>
                <TableCell>{row.titleEn || "—"}</TableCell>
                <TableCell>{row.slug}</TableCell>
                {resource === "topics" ? null : (
                  <TableCell>{row.topicSlug}</TableCell>
                )}
                <TableCell>{row.status}</TableCell>
              </TableRow>
            ))}
          </TableBody>
        </Table>
      ) : null}
    </div>
  );
}
