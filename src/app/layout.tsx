import "./globals.css";

export const metadata = {
  title: "CFB Tracker",
  description: "College Football Dynasty Tracker"
};

export default function RootLayout({
  children
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
