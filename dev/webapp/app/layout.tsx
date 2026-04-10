import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Spot3",
  description: "Spot3 streaming MVP",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
