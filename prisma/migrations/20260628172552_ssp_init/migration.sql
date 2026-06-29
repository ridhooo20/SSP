-- CreateEnum
CREATE TYPE "public"."UserStatus" AS ENUM ('ACTIVE', 'INACTIVE');

-- CreateEnum
CREATE TYPE "public"."RoleType" AS ENUM ('SUPER_ADMIN', 'MANAGEMENT', 'ADMIN_HR', 'ADMIN_GA', 'ADMIN_IT', 'ADMIN_LAYANAN', 'ADMIN_K3', 'EMPLOYEE');

-- CreateEnum
CREATE TYPE "public"."ModuleType" AS ENUM ('HR', 'LAYANAN', 'GA', 'IT', 'ADMINISTRASI', 'K3');

-- CreateEnum
CREATE TYPE "public"."SubmissionStatus" AS ENUM ('DRAFT', 'SUBMITTED', 'IN_REVIEW', 'APPROVED', 'REJECTED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "public"."ApprovalStatus" AS ENUM ('PENDING', 'APPROVED', 'REJECTED', 'SKIPPED');

-- CreateEnum
CREATE TYPE "public"."LayananType" AS ENUM ('VEHICLE', 'MEETING_ROOM', 'MESS_ROOM');

-- CreateEnum
CREATE TYPE "public"."VehicleFuelType" AS ENUM ('SOLAR', 'PERTALITE', 'PERTAMAX', 'DEXLITE', 'OTHER');

-- CreateEnum
CREATE TYPE "public"."VehicleStatus" AS ENUM ('AVAILABLE', 'BOOKED', 'MAINTENANCE');

-- CreateEnum
CREATE TYPE "public"."MessRoomType" AS ENUM ('SINGLE', 'DOUBLE');

-- CreateEnum
CREATE TYPE "public"."MessRoomStatus" AS ENUM ('READY', 'OCCUPIED', 'MAINTENANCE');

-- CreateEnum
CREATE TYPE "public"."HrRequestType" AS ENUM ('CUTI', 'IZIN', 'SAKIT', 'LEMBUR');

-- CreateEnum
CREATE TYPE "public"."GaActivityType" AS ENUM ('SOSIAL_KEAGAMAAN', 'OLAHRAGA', 'PARTISIPASI', 'COMDEV', 'UNDANGAN', 'PENDAMPINGAN', 'TAMU');

-- CreateEnum
CREATE TYPE "public"."ItCategory" AS ENUM ('JARINGAN', 'LAPTOP', 'WIFI', 'CCTV', 'DESAIN_SPANDUK', 'TWIBBON', 'BANNER');

-- CreateEnum
CREATE TYPE "public"."ItPriority" AS ENUM ('LOW', 'MEDIUM', 'HIGH');

-- CreateEnum
CREATE TYPE "public"."SuratType" AS ENUM ('SURAT_MASUK', 'SURAT_KELUAR', 'NDUP');

-- CreateEnum
CREATE TYPE "public"."NotificationType" AS ENUM ('INFO', 'SUCCESS', 'WARNING', 'ERROR');

-- CreateTable
CREATE TABLE "public"."Department" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Department_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Position" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "level" INTEGER NOT NULL DEFAULT 1,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Position_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."User" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "status" "public"."UserStatus" NOT NULL DEFAULT 'ACTIVE',
    "lastLogin" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Employee" (
    "id" TEXT NOT NULL,
    "nik" TEXT NOT NULL,
    "fullName" TEXT NOT NULL,
    "phone" TEXT,
    "address" TEXT,
    "gender" TEXT,
    "birthDate" TIMESTAMP(3),
    "joinDate" TIMESTAMP(3),
    "photo" TEXT,
    "annualLeave" INTEGER NOT NULL DEFAULT 12,
    "leaveRemaining" INTEGER NOT NULL DEFAULT 12,
    "status" "public"."UserStatus" NOT NULL DEFAULT 'ACTIVE',
    "userId" TEXT,
    "departmentId" TEXT NOT NULL,
    "positionId" TEXT NOT NULL,
    "supervisorId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Employee_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Role" (
    "id" TEXT NOT NULL,
    "name" "public"."RoleType" NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Role_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Permission" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "module" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Permission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."UserRole" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "roleId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserRole_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."RolePermission" (
    "id" TEXT NOT NULL,
    "roleId" TEXT NOT NULL,
    "permissionId" TEXT NOT NULL,

    CONSTRAINT "RolePermission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Submission" (
    "id" TEXT NOT NULL,
    "documentNumber" TEXT,
    "title" TEXT NOT NULL,
    "module" "public"."ModuleType" NOT NULL,
    "status" "public"."SubmissionStatus" NOT NULL DEFAULT 'SUBMITTED',
    "requesterId" TEXT NOT NULL,
    "currentStep" INTEGER NOT NULL DEFAULT 1,
    "currentApproverId" TEXT,
    "submittedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Submission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ApprovalFlow" (
    "id" TEXT NOT NULL,
    "module" "public"."ModuleType" NOT NULL,
    "documentType" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ApprovalFlow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ApprovalStep" (
    "id" TEXT NOT NULL,
    "flowId" TEXT NOT NULL,
    "stepOrder" INTEGER NOT NULL,
    "role" "public"."RoleType" NOT NULL,
    "title" TEXT NOT NULL,
    "required" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "ApprovalStep_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ApprovalTrack" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "approvalStepId" TEXT,
    "approverId" TEXT,
    "status" "public"."ApprovalStatus" NOT NULL DEFAULT 'PENDING',
    "notes" TEXT,
    "actionAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ApprovalTrack_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."HrForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "requestType" "public"."HrRequestType" NOT NULL,
    "startDate" TIMESTAMP(3) NOT NULL,
    "endDate" TIMESTAMP(3) NOT NULL,
    "reason" TEXT NOT NULL,
    "attachmentUrgent" TEXT,

    CONSTRAINT "HrForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."LayananForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "type" "public"."LayananType" NOT NULL,
    "description" TEXT,
    "startDate" TIMESTAMP(3),
    "endDate" TIMESTAMP(3),
    "vehicleId" TEXT,
    "roomId" TEXT,
    "messRoomId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LayananForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."GaActivityForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "activityType" "public"."GaActivityType" NOT NULL,
    "timeScheduled" TIMESTAMP(3) NOT NULL,
    "location" TEXT NOT NULL,
    "target" TEXT NOT NULL,
    "purpose" TEXT NOT NULL,
    "documentation" TEXT,

    CONSTRAINT "GaActivityForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ItHelpdeskForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "category" "public"."ItCategory" NOT NULL,
    "priority" "public"."ItPriority" NOT NULL DEFAULT 'MEDIUM',
    "description" TEXT NOT NULL,
    "resolvedAt" TIMESTAMP(3),
    "resolution" TEXT,

    CONSTRAINT "ItHelpdeskForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SuratForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "type" "public"."SuratType" NOT NULL,
    "nomorSurat" TEXT,
    "tanggalSurat" TIMESTAMP(3),
    "perihal" TEXT NOT NULL,
    "disposisiDari" TEXT,
    "disposisiKe" TEXT,
    "ndupSpesifikasi" TEXT,

    CONSTRAINT "SuratForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."StationeryForm" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,

    CONSTRAINT "StationeryForm_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Vehicle" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "plateNumber" TEXT NOT NULL,
    "brand" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "year" INTEGER,
    "status" "public"."VehicleStatus" NOT NULL DEFAULT 'AVAILABLE',
    "driverName" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Vehicle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."FuelLog" (
    "id" TEXT NOT NULL,
    "vehicleId" TEXT NOT NULL,
    "liters" DOUBLE PRECISION,
    "price" DOUBLE PRECISION,
    "fuelType" "public"."VehicleFuelType" NOT NULL,
    "mileage" INTEGER,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "FuelLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."MeetingRoom" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "capacity" INTEGER NOT NULL,
    "location" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MeetingRoom_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."MessRoom" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "type" "public"."MessRoomType" NOT NULL,
    "status" "public"."MessRoomStatus" NOT NULL DEFAULT 'READY',
    "occupantName" TEXT,
    "checkIn" TIMESTAMP(3),
    "checkOut" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "MessRoom_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."StationeryStock" (
    "id" TEXT NOT NULL,
    "itemName" TEXT NOT NULL,
    "stock" INTEGER NOT NULL DEFAULT 0,
    "unit" TEXT NOT NULL,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StationeryStock_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."StationeryLog" (
    "id" TEXT NOT NULL,
    "stationeryFormId" TEXT,
    "stationeryId" TEXT NOT NULL,
    "employeeId" TEXT,
    "quantity" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "StationeryLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."K3Form" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "medicalCheckupSummary" TEXT,
    "kasusPAK" INTEGER NOT NULL DEFAULT 0,
    "countFatality" INTEGER NOT NULL DEFAULT 0,
    "countDisability" INTEGER NOT NULL DEFAULT 0,
    "countMedicalTreatment" INTEGER NOT NULL DEFAULT 0,
    "countFirstAid" INTEGER NOT NULL DEFAULT 0,
    "countPropertyDamage" INTEGER NOT NULL DEFAULT 0,
    "countNearMiss" INTEGER NOT NULL DEFAULT 0,
    "unsafeActionLogs" TEXT,
    "unsafeConditionLogs" TEXT,
    "statusPenyelesaian" TEXT NOT NULL DEFAULT 'OPEN',
    "limbahB3Volume" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "limbahNonB3Volume" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "logKasusPencemaran" TEXT,
    "monitoringTanaman" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "K3Form_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Attachment" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT NOT NULL,
    "originalName" TEXT NOT NULL,
    "fileName" TEXT NOT NULL,
    "filePath" TEXT NOT NULL,
    "mimeType" TEXT NOT NULL,
    "fileSize" INTEGER NOT NULL,
    "uploadedBy" TEXT NOT NULL,
    "uploadedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Attachment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AuditLog" (
    "id" TEXT NOT NULL,
    "submissionId" TEXT,
    "userId" TEXT,
    "module" "public"."ModuleType",
    "action" TEXT NOT NULL,
    "method" TEXT,
    "targetId" TEXT,
    "description" TEXT,
    "ipAddress" TEXT,
    "userAgent" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AuditLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Notification" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "message" TEXT NOT NULL,
    "type" "public"."NotificationType" NOT NULL DEFAULT 'INFO',
    "isRead" BOOLEAN NOT NULL DEFAULT false,
    "readAt" TIMESTAMP(3),
    "url" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Notification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Menu" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "icon" TEXT,
    "path" TEXT NOT NULL,
    "order" INTEGER NOT NULL,
    "permissionCode" TEXT NOT NULL,

    CONSTRAINT "Menu_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."NotificationTemplate" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "body" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "NotificationTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."SystemSetting" (
    "id" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "description" TEXT,

    CONSTRAINT "SystemSetting_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."AppVersion" (
    "id" TEXT NOT NULL,
    "version" TEXT NOT NULL,
    "build" INTEGER NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AppVersion_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Department_code_key" ON "public"."Department"("code");

-- CreateIndex
CREATE UNIQUE INDEX "Position_code_key" ON "public"."Position"("code");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "public"."User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Employee_nik_key" ON "public"."Employee"("nik");

-- CreateIndex
CREATE UNIQUE INDEX "Employee_userId_key" ON "public"."Employee"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "Role_name_key" ON "public"."Role"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Permission_code_key" ON "public"."Permission"("code");

-- CreateIndex
CREATE UNIQUE INDEX "UserRole_userId_roleId_key" ON "public"."UserRole"("userId", "roleId");

-- CreateIndex
CREATE UNIQUE INDEX "RolePermission_roleId_permissionId_key" ON "public"."RolePermission"("roleId", "permissionId");

-- CreateIndex
CREATE UNIQUE INDEX "Submission_documentNumber_key" ON "public"."Submission"("documentNumber");

-- CreateIndex
CREATE UNIQUE INDEX "HrForm_submissionId_key" ON "public"."HrForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "LayananForm_submissionId_key" ON "public"."LayananForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "GaActivityForm_submissionId_key" ON "public"."GaActivityForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "ItHelpdeskForm_submissionId_key" ON "public"."ItHelpdeskForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "SuratForm_submissionId_key" ON "public"."SuratForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "StationeryForm_submissionId_key" ON "public"."StationeryForm"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "Vehicle_code_key" ON "public"."Vehicle"("code");

-- CreateIndex
CREATE UNIQUE INDEX "Vehicle_plateNumber_key" ON "public"."Vehicle"("plateNumber");

-- CreateIndex
CREATE UNIQUE INDEX "MessRoom_code_key" ON "public"."MessRoom"("code");

-- CreateIndex
CREATE UNIQUE INDEX "StationeryStock_itemName_key" ON "public"."StationeryStock"("itemName");

-- CreateIndex
CREATE UNIQUE INDEX "K3Form_submissionId_key" ON "public"."K3Form"("submissionId");

-- CreateIndex
CREATE UNIQUE INDEX "NotificationTemplate_code_key" ON "public"."NotificationTemplate"("code");

-- CreateIndex
CREATE UNIQUE INDEX "SystemSetting_key_key" ON "public"."SystemSetting"("key");

-- AddForeignKey
ALTER TABLE "public"."Employee" ADD CONSTRAINT "Employee_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Employee" ADD CONSTRAINT "Employee_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES "public"."Department"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Employee" ADD CONSTRAINT "Employee_positionId_fkey" FOREIGN KEY ("positionId") REFERENCES "public"."Position"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Employee" ADD CONSTRAINT "Employee_supervisorId_fkey" FOREIGN KEY ("supervisorId") REFERENCES "public"."Employee"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserRole" ADD CONSTRAINT "UserRole_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."UserRole" ADD CONSTRAINT "UserRole_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES "public"."Role"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."RolePermission" ADD CONSTRAINT "RolePermission_roleId_fkey" FOREIGN KEY ("roleId") REFERENCES "public"."Role"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."RolePermission" ADD CONSTRAINT "RolePermission_permissionId_fkey" FOREIGN KEY ("permissionId") REFERENCES "public"."Permission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Submission" ADD CONSTRAINT "Submission_requesterId_fkey" FOREIGN KEY ("requesterId") REFERENCES "public"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Submission" ADD CONSTRAINT "Submission_currentApproverId_fkey" FOREIGN KEY ("currentApproverId") REFERENCES "public"."User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ApprovalStep" ADD CONSTRAINT "ApprovalStep_flowId_fkey" FOREIGN KEY ("flowId") REFERENCES "public"."ApprovalFlow"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ApprovalTrack" ADD CONSTRAINT "ApprovalTrack_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ApprovalTrack" ADD CONSTRAINT "ApprovalTrack_approvalStepId_fkey" FOREIGN KEY ("approvalStepId") REFERENCES "public"."ApprovalStep"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ApprovalTrack" ADD CONSTRAINT "ApprovalTrack_approverId_fkey" FOREIGN KEY ("approverId") REFERENCES "public"."User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."HrForm" ADD CONSTRAINT "HrForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."LayananForm" ADD CONSTRAINT "LayananForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."LayananForm" ADD CONSTRAINT "LayananForm_vehicleId_fkey" FOREIGN KEY ("vehicleId") REFERENCES "public"."Vehicle"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."LayananForm" ADD CONSTRAINT "LayananForm_roomId_fkey" FOREIGN KEY ("roomId") REFERENCES "public"."MeetingRoom"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."LayananForm" ADD CONSTRAINT "LayananForm_messRoomId_fkey" FOREIGN KEY ("messRoomId") REFERENCES "public"."MessRoom"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."GaActivityForm" ADD CONSTRAINT "GaActivityForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."ItHelpdeskForm" ADD CONSTRAINT "ItHelpdeskForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."SuratForm" ADD CONSTRAINT "SuratForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StationeryForm" ADD CONSTRAINT "StationeryForm_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."FuelLog" ADD CONSTRAINT "FuelLog_vehicleId_fkey" FOREIGN KEY ("vehicleId") REFERENCES "public"."Vehicle"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StationeryLog" ADD CONSTRAINT "StationeryLog_stationeryId_fkey" FOREIGN KEY ("stationeryId") REFERENCES "public"."StationeryStock"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StationeryLog" ADD CONSTRAINT "StationeryLog_stationeryFormId_fkey" FOREIGN KEY ("stationeryFormId") REFERENCES "public"."StationeryForm"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."StationeryLog" ADD CONSTRAINT "StationeryLog_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES "public"."Employee"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."K3Form" ADD CONSTRAINT "K3Form_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Attachment" ADD CONSTRAINT "Attachment_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AuditLog" ADD CONSTRAINT "AuditLog_submissionId_fkey" FOREIGN KEY ("submissionId") REFERENCES "public"."Submission"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."AuditLog" ADD CONSTRAINT "AuditLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Notification" ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
