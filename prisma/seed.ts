import {
  PrismaClient,
  RoleType,
  UserStatus,
  VehicleStatus,
  MessRoomType,
  MessRoomStatus,
} from "@prisma/client";
import bcrypt from "bcrypt";

const prisma = new PrismaClient();

// Fungsi enkripsi password menggunakan bcrypt dengan salt rounds = 10
// Menghasilkan hash standar yang kompatibel dengan Auth.js / NextAuth.js
function hashPassword(password: string): string {
  return bcrypt.hashSync(password, 10);
}

async function main() {
  console.log("🚀 Memulai proses seeding database...");

  // 1. CLEAR EXISTING DATA
  // Eksekusi urutan penghapusan dari tabel child ke parent agar tidak melanggar foreign key constraints
  await prisma.userRole.deleteMany({});
  await prisma.rolePermission.deleteMany({});
  await prisma.permission.deleteMany({});
  await prisma.employee.deleteMany({});
  await prisma.user.deleteMany({});
  await prisma.role.deleteMany({});
  await prisma.position.deleteMany({});
  await prisma.department.deleteMany({});
  await prisma.vehicle.deleteMany({});
  await prisma.meetingRoom.deleteMany({});
  await prisma.messRoom.deleteMany({});
  await prisma.stationeryStock.deleteMany({});

  console.log("🧹 Data lama berhasil dibersihkan.");

  // 2. SEED DEPARTMENTS
  console.log("📦 Seeding Department...");
  const deptHr = await prisma.department.create({
    data: {
      code: "HRD",
      name: "Human Resources & General Affair",
      description: "Divisi pengelola SDM dan kebutuhan umum kantor",
    },
  });
  const deptOps = await prisma.department.create({
    data: {
      code: "OPS",
      name: "Operation & Maintenance",
      description: "Divisi teknis operasional pembangkit PLTU",
    },
  });
  const deptK3 = await prisma.department.create({
    data: {
      code: "HSE",
      name: "Health, Safety, & Environment (K3)",
      description: "Divisi keselamatan kerja dan pengelolaan lingkungan",
    },
  });
  const deptIt = await prisma.department.create({
    data: {
      code: "ITD",
      name: "Information Technology Division",
      description: "Divisi infrastruktur jaringan dan sistem informasi",
    },
  });

  // 3. SEED POSITIONS
  console.log("💼 Seeding Position...");
  const posGm = await prisma.position.create({
    data: { code: "GM", name: "General Manager", level: 1 },
  });
  const posMgr = await prisma.position.create({
    data: { code: "MGR", name: "Manager Supporting", level: 2 },
  });
  const posSpv = await prisma.position.create({
    data: { code: "SPV", name: "Supervisor / Officer", level: 3 },
  });
  const posStaff = await prisma.position.create({
    data: { code: "STF", name: "Staff Karyawan", level: 4 },
  });

  // 4. SEED ROLES
  console.log("👑 Seeding Roles...");
  const rolesToCreate = Object.values(RoleType);
  const roleMap: Record<string, any> = {};

  for (const roleName of rolesToCreate) {
    const createdRole = await prisma.role.create({
      data: {
        name: roleName,
        description: `Hak akses tingkat sistem untuk kelompok pengguna ${roleName}`,
      },
    });
    roleMap[roleName] = createdRole;
  }

  // 5. SEED PERMISSIONS
  console.log("🔒 Seeding Permissions...");
  const permissionsData = [
    {
      code: "HR_VIEW",
      module: "HR",
      action: "VIEW",
      description: "Melihat data modul HR",
    },
    {
      code: "HR_CREATE",
      module: "HR",
      action: "CREATE",
      description: "Membuat dokumen cuti/izin",
    },
    {
      code: "HR_APPROVE",
      module: "HR",
      action: "APPROVE",
      description: "Menyetujui permohonan HR",
    },
    {
      code: "GA_VIEW",
      module: "GA",
      action: "VIEW",
      description: "Melihat log kegiatan GA",
    },
    {
      code: "IT_MANAGE",
      module: "IT",
      action: "MANAGE",
      description: "Mengelola penugasan tiket IT Helpdesk",
    },
    {
      code: "K3_REPORT",
      module: "K3",
      action: "CREATE",
      description: "Mengisi laporan bulanan K3/HSE",
    },
  ];

  for (const perm of permissionsData) {
    const createdPerm = await prisma.permission.create({ data: perm });
    // Hubungkan PERMISSION langsung ke SUPER_ADMIN sebagai kontrol penuh default
    await prisma.rolePermission.create({
      data: {
        roleId: roleMap[RoleType.SUPER_ADMIN].id,
        permissionId: createdPerm.id,
      },
    });
  }

  // 6. SEED USERS & EMPLOYEES (Password menggunakan Bcrypt)
  console.log("👤 Seeding Users & Employees...");
  const sharedPassword = hashPassword("12345678");

  const usersData = [
    {
      email: "admin@ssp.co.id",
      role: RoleType.SUPER_ADMIN,
      name: "Ridho Mulya SuperAdmin",
      nik: "SSP-001",
      deptId: deptIt.id,
      posId: posGm.id,
    },
    {
      email: "hr@ssp.co.id",
      role: RoleType.ADMIN_HR,
      name: "Siti Aminah HR",
      nik: "SSP-002",
      deptId: deptHr.id,
      posId: posSpv.id,
    },
    {
      email: "ga@ssp.co.id",
      role: RoleType.ADMIN_GA,
      name: "Ahmad Subarjo GA",
      nik: "SSP-003",
      deptId: deptHr.id,
      posId: posStaff.id,
    },
    {
      email: "it@ssp.co.id",
      role: RoleType.ADMIN_IT,
      name: "Cerzy Ravnx IT Support",
      nik: "SSP-004",
      deptId: deptIt.id,
      posId: posSpv.id,
    },
    {
      email: "k3@ssp.co.id",
      role: RoleType.ADMIN_K3,
      name: "Budi Santoso Safety HSE",
      nik: "SSP-005",
      deptId: deptK3.id,
      posId: posSpv.id,
    },
    {
      email: "management@ssp.co.id",
      role: RoleType.MANAGEMENT,
      name: "Iwan Wijaya Manager",
      nik: "SSP-006",
      deptId: deptOps.id,
      posId: posMgr.id,
    },
    {
      email: "employee@ssp.co.id",
      role: RoleType.EMPLOYEE,
      name: "Rian Hidayat Staff",
      nik: "SSP-007",
      deptId: deptOps.id,
      posId: posStaff.id,
    },
  ];

  for (const u of usersData) {
    // A. Buat Akun Autentikasi User
    const createdUser = await prisma.user.create({
      data: {
        email: u.email,
        password: sharedPassword,
        status: UserStatus.ACTIVE,
      },
    });

    // B. Hubungkan User dengan Role di tabel pivot UserRole
    await prisma.userRole.create({
      data: {
        userId: createdUser.id,
        roleId: roleMap[u.role].id,
      },
    });

    // C. Buat Profile Biodata Karyawan Terpaut
    await prisma.employee.create({
      data: {
        nik: u.nik,
        fullName: u.name,
        phone: "08123456789" + u.nik.split("-")[1],
        address: "Kompleks Mes Karyawan PLTU MT Sumbagsel-1, Sumatera Selatan",
        gender: "Laki-Laki",
        birthDate: new Date("1996-05-15"),
        joinDate: new Date("2024-01-01"),
        annualLeave: 12,
        leaveRemaining: 12,
        status: UserStatus.ACTIVE,
        userId: createdUser.id,
        departmentId: u.deptId,
        positionId: u.posId,
      },
    });
  }

  // 7. SEED DATA OPERASIONAL MASTER DATA DUMMY
  console.log("🚗 Seeding Kendaraan Dinas Dummy...");
  await prisma.vehicle.createMany({
    data: [
      {
        code: "VHC-01",
        plateNumber: "BG 1234 AA",
        brand: "Toyota",
        type: "Innova Venturer",
        status: VehicleStatus.AVAILABLE,
        driverName: "Pak Joko",
      },
      {
        code: "VHC-02",
        plateNumber: "BG 5678 BB",
        brand: "Mitsubishi",
        type: "Triton 4x4",
        status: VehicleStatus.AVAILABLE,
        driverName: "Pak Rusdi",
      },
      {
        code: "VHC-03",
        plateNumber: "BG 9012 CC",
        brand: "Toyota",
        type: "Hiace Commuter",
        status: VehicleStatus.MAINTENANCE,
        driverName: "Tidak Ada",
      },
    ],
  });

  console.log("🏛️ Seeding Ruang Rapat Dummy...");
  await prisma.meetingRoom.createMany({
    data: [
      {
        name: "Ruang Rapat Utama (Arka)",
        capacity: 25,
        location: "Gedung Utama Lantai 2",
      },
      {
        name: "Ruang Rapat Teknis",
        capacity: 12,
        location: "Gedung O&M Lantai 1",
      },
    ],
  });

  console.log("🛏️ Seeding Kamar Mess Living House Dummy...");
  await prisma.messRoom.createMany({
    data: [
      {
        code: "MESS-A01",
        type: MessRoomType.SINGLE,
        status: MessRoomStatus.READY,
      },
      {
        code: "MESS-A02",
        type: MessRoomType.SINGLE,
        status: MessRoomStatus.OCCUPIED,
        occupantName: "Rian Hidayat",
      },
      {
        code: "MESS-B01",
        type: MessRoomType.DOUBLE,
        status: MessRoomStatus.READY,
      },
    ],
  });

  console.log("✏️ Seeding Master ATK (Stationery)...");
  await prisma.stationeryStock.createMany({
    data: [
      { itemName: "Kertas HVS A4 80gr Sinar Dunia", stock: 50, unit: "Rim" },
      { itemName: "Pulpen Ballliner Hitam Pentel", stock: 120, unit: "Pcs" },
      { itemName: "Buku Nota Dinas Logbook Harian", stock: 35, unit: "Buku" },
    ],
  });

  console.log(
    "\n✨ Seeding sukses total! Seluruh data master dan akun pengujian menggunakan bcrypt berhasil dikonfigurasi.",
  );
  console.log(
    "-----------------------------------------------------------------------------------",
  );
  console.log("Informasi Akun Pengujian (Password Seluruh Akun: 12345678):");
  console.log("🟢 [SUPER_ADMIN]  -> admin@ssp.co.id");
  console.log("🟢 [ADMIN_HR]     -> hr@ssp.co.id");
  console.log("🟢 [ADMIN_GA]     -> ga@ssp.co.id");
  console.log("🟢 [ADMIN_IT]     -> it@ssp.co.id");
  console.log("🟢 [ADMIN_K3]     -> k3@ssp.co.id");
  console.log("🟢 [MANAGEMENT]   -> management@ssp.co.id");
  console.log("🟢 [EMPLOYEE]     -> employee@ssp.co.id");
  console.log(
    "-----------------------------------------------------------------------------------",
  );
}

main()
  .catch((e) => {
    console.error("🔴 Terjadi kesalahan saat melakukan seeding data:", e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
