import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "It Depends",
  description: "Share pages for It Depends / Дилеми BA",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="uk">
      <body>{children}</body>
    </html>
  );
}
