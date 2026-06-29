// src/components/layout/Sidebar.tsx
import { auth } from "../../auth"; // <-- DIUBAH MENJADI INI (Naik 2 tingkat ke src/auth.ts)
import Link from "next/link";

interface MenuItem {
  title: string;
  path: string;
  roles: string[];
}

const menuItems: MenuItem[] = [
  {
    title: "Overview Dashboard",
    path: "/dashboard",
    roles: [
      "SUPER_ADMIN",
      "MANAGEMENT",
      "ADMIN_HR",
      "ADMIN_GA",
      "ADMIN_IT",
      "ADMIN_K3",
      "EMPLOYEE",
    ],
  },
  {
    title: "Manajemen Karyawan & Cuti",
    path: "/dashboard/hr",
    roles: ["SUPER_ADMIN", "ADMIN_HR"],
  },
  {
    title: "Fasilitas & Kendaraan (GA)",
    path: "/dashboard/ga",
    roles: ["SUPER_ADMIN", "ADMIN_GA"],
  },
  {
    title: "IT Helpdesk Ticket",
    path: "/dashboard/it",
    roles: ["SUPER_ADMIN", "ADMIN_IT", "EMPLOYEE"],
  },
  {
    title: "Laporan HSE / K3",
    path: "/dashboard/k3",
    roles: ["SUPER_ADMIN", "ADMIN_K3"],
  },
  {
    title: "Laporan Eksekutif",
    path: "/dashboard/management",
    roles: ["SUPER_ADMIN", "MANAGEMENT"],
  },
];

export async function Sidebar() {
  const session = await auth();
  const userRole = session?.user?.role || "EMPLOYEE";

  const allowedMenus = menuItems.filter((item) =>
    item.roles.includes(userRole),
  );

  return (
    <aside className="w-64 h-screen bg-slate-900 text-white p-4 flex flex-col justify-between">
      <div>
        <div className="mb-8 px-2 font-bold text-lg border-b border-slate-700 pb-4">
          SSP Supporting Apps
          <div className="text-xs text-emerald-400 font-mono mt-1">
            Role: {userRole}
          </div>
        </div>
        <nav className="space-y-1">
          {allowedMenus.map((menu) => (
            <Link
              key={menu.path}
              href={menu.path}
              className="block px-3 py-2 rounded-md text-sm font-medium hover:bg-slate-800 transition-colors"
            >
              {menu.title}
            </Link>
          ))}
        </nav>
      </div>
      <div className="text-xs text-slate-400 px-2">
        Logged in as: <br />
        <span className="text-slate-200">{session?.user?.email}</span>
      </div>
    </aside>
  );
}
