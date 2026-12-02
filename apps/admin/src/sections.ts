export type AdminSection = {
  name: string;
  path: string;
  label: string;
  note: string;
};

export const sections: AdminSection[] = [
  {
    name: "topics",
    path: "/topics",
    label: "Topics",
    note: "The topics grid will show up here once Nest exposes /admin/topics.",
  },
  {
    name: "dilemmas",
    path: "/dilemmas",
    label: "Dilemmas",
    note: "The dilemmas grid will show up here once Nest exposes /admin/dilemmas.",
  },
  {
    name: "practices",
    path: "/practices",
    label: "Practices",
    note: "The practices grid will show up here once Nest exposes /admin/practices.",
  },
  {
    name: "follow-ups",
    path: "/follow-ups",
    label: "How about you?",
    note: "This section arrives with the other /admin content endpoints.",
  },
  {
    name: "dictionaries",
    path: "/dictionaries",
    label: "Reference data",
    note: "Categories, tags, and context will show up here.",
  },
  {
    name: "comments",
    path: "/comments",
    label: "Comments",
    note: "The comments grid and moderation queue are not connected yet.",
  },
  {
    name: "settings",
    path: "/settings",
    label: "Settings",
    note: "Keys such as vote_threshold will be edited here, without an app release.",
  },
  {
    name: "legal",
    path: "/legal",
    label: "Legal documents",
    note: "Terms, Privacy Policy, and commenting rules, with versions.",
  },
  {
    name: "users",
    path: "/users",
    label: "Users",
    note: "User records and GDPR export will show up here. The full record is admin-only.",
  },
];
