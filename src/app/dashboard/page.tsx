// src/app/dashboard/page.tsx
import { auth } from "../../auth"; // <-- Naik 2 tingkat ke src/auth.ts
import { Sidebar } from "../../components/layout/Sidebar"; // <-- Naik 2 tingkat ke src/components
import { redirect } from "next/navigation";

export default async function DashboardPage() {
  const session = await auth();

  // Proteksi jika session kosong
  if (!session) redirect("/login");

  const role = session.user.role;

  return (
    <div className="flex bg-slate-50 min-h-screen">
      <Sidebar />
      <main className="flex-1 p-8 text-slate-800">
        <h1 className="text-2xl font-bold mb-4">
          Selamat Datang, {session.user.email} 👋
        </h1>

        {/* Render Konten Berdasarkan Role */}
        {role === "SUPER_ADMIN" && (
          <div className="bg-red-50 border border-red-200 p-4 rounded-lg mb-4">
            <h2 className="font-semibold text-red-800">
              Panel Kontrol Super Admin
            </h2>
            <p className="text-sm text-red-600">
              Widget khusus pemantauan sistem utama.
            </p>
          </div>
        )}

        {role === "ADMIN_HR" && (
          <div className="bg-blue-50 border border-blue-200 p-4 rounded-lg">
            <h2 className="font-semibold text-blue-800">
              Ringkasan Pengajuan Cuti
            </h2>
            <p className="text-sm text-blue-600">
              Menampilkan berkas masuk milik staf.
            </p>
          </div>
        )}

        <div className="bg-white p-6 rounded-lg shadow-sm mt-4 text-slate-600">
          <p>Konten ringkasan operasional modul umum dapat diakses di sini.</p>
        </div>
      </main>
    </div>
  );
}
