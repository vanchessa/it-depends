export type AdminSection = {
  name: string;
  path: string;
  label: string;
  note: string;
};

export const sections: AdminSection[] = [
  {
    name: "users",
    path: "/users",
    label: "Users",
    note: "User records and GDPR export will show up here. The full record is admin-only.",
  },
  {
    name: "topics",
    path: "/topics",
    label: "Theories",
    note: "Theories stored in the database. The record is still called a topic.",
  },
  {
    name: "dilemmas",
    path: "/dilemmas",
    label: "Dilemmas",
    note: "Dilemmas stored in the database.",
  },
  {
    name: "practices",
    path: "/practices",
    label: "Practices",
    note: "Practices stored in the database.",
  },
  {
    name: "dictionaries",
    path: "/dictionaries",
    label: "Reference data",
    note: "Categories, tags, and context will show up here.",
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
];
