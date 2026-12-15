-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('ADMIN', 'DRIVER', 'EXECUTIVE');

-- CreateEnum
CREATE TYPE "VehicleStatus" AS ENUM ('READY', 'IN_REPAIR');

-- CreateEnum
CREATE TYPE "GarageSpecialization" AS ENUM ('GENERAL', 'ENGINE', 'ELECTRICAL', 'SUSPENSION', 'BODY_PAINT', 'TIRES');

-- CreateEnum
CREATE TYPE "OilGrade" AS ENUM ('MINERAL', 'SEMI_SYNTHETIC', 'FULLY_SYNTHETIC');

-- CreateEnum
CREATE TYPE "RepairType" AS ENUM ('GENERAL', 'EMERGENCY', 'MAINTENANCE');

-- CreateEnum
CREATE TYPE "RepairStatus" AS ENUM ('PENDING', 'IN_PROGRESS', 'AWAITING_APPROVAL', 'APPROVED', 'REJECTED', 'COMPLETED');

-- CreateEnum
CREATE TYPE "AlertType" AS ENUM ('OIL_CHANGE', 'TIRE_CHANGE', 'INSPECTION', 'OTHER');

-- CreateTable
CREATE TABLE "vehicle_types" (
    "type_id" SERIAL NOT NULL,
    "type_name" VARCHAR(50) NOT NULL,
    "oil_interval_mineral_km" INTEGER NOT NULL DEFAULT 5000,
    "oil_interval_semi_synthetic_km" INTEGER NOT NULL DEFAULT 7000,
    "oil_interval_fully_synthetic_km" INTEGER NOT NULL DEFAULT 10000,
    "tire_change_interval_km" INTEGER NOT NULL DEFAULT 50000,

    CONSTRAINT "vehicle_types_pkey" PRIMARY KEY ("type_id")
);

-- CreateTable
CREATE TABLE "drivers" (
    "driver_id" SERIAL NOT NULL,
    "full_name" VARCHAR(100) NOT NULL,
    "phone" VARCHAR(10) NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "drivers_pkey" PRIMARY KEY ("driver_id")
);

-- CreateTable
CREATE TABLE "users" (
    "user_id" SERIAL NOT NULL,
    "username" VARCHAR(100) NOT NULL,
    "password_hash" VARCHAR(255) NOT NULL,
    "role" "UserRole" NOT NULL DEFAULT 'DRIVER',
    "driver_id" INTEGER,
    "full_name" VARCHAR(100),
    "email" VARCHAR(100),
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "last_login" TIMESTAMP(3),

    CONSTRAINT "users_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "vehicles" (
    "vehicle_id" SERIAL NOT NULL,
    "license_plate" VARCHAR(20) NOT NULL,
    "type_id" INTEGER NOT NULL,
    "driver_id" INTEGER,
    "brand" VARCHAR(100),
    "model" VARCHAR(100),
    "year" INTEGER,
    "color" VARCHAR(50),
    "status" "VehicleStatus" NOT NULL DEFAULT 'READY',
    "oil_interval_mineral_km" INTEGER,
    "oil_interval_semi_synthetic_km" INTEGER,
    "oil_interval_fully_synthetic_km" INTEGER,
    "tire_change_interval_km" INTEGER,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "vehicles_pkey" PRIMARY KEY ("vehicle_id")
);

-- CreateTable
CREATE TABLE "mileage_logs" (
    "mileage_id" SERIAL NOT NULL,
    "vehicle_id" INTEGER NOT NULL,
    "record_date" DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "record_month" DATE,
    "mileage_start" INTEGER NOT NULL,
    "mileage_end" INTEGER NOT NULL,
    "distance_km" INTEGER,
    "recorded_by" INTEGER NOT NULL,

    CONSTRAINT "mileage_logs_pkey" PRIMARY KEY ("mileage_id")
);

-- CreateTable
CREATE TABLE "garages" (
    "garage_id" SERIAL NOT NULL,
    "garage_name" VARCHAR(100) NOT NULL,
    "specialization" "GarageSpecialization"[] DEFAULT ARRAY['GENERAL']::"GarageSpecialization"[],
    "phone" VARCHAR(10),
    "address" VARCHAR(50),
    "sub_district" VARCHAR(50),
    "district" VARCHAR(50),
    "province" VARCHAR(50),
    "postal_code" VARCHAR(10),
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "garages_pkey" PRIMARY KEY ("garage_id")
);

-- CreateTable
CREATE TABLE "repair_requests" (
    "request_id" SERIAL NOT NULL,
    "vehicle_id" INTEGER NOT NULL,
    "driver_id" INTEGER NOT NULL,
    "request_date" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "issue_description" TEXT NOT NULL,
    "mileage_at_repair" INTEGER,
    "repair_type" "RepairType" NOT NULL DEFAULT 'GENERAL',
    "status" "RepairStatus" NOT NULL DEFAULT 'PENDING',
    "garage_id" INTEGER,
    "estimated_cost" DECIMAL(10,2),
    "repair_start_date" DATE,
    "estimated_end_date" DATE,
    "repair_end_date" DATE,
    "repair_detail" TEXT,
    "receipt_image" VARCHAR(500),
    "parts_cost" DECIMAL(10,2),
    "labor_cost" DECIMAL(10,2),
    "total_cost" DECIMAL(10,2),
    "note" TEXT,
    "oil_grade" "OilGrade",
    "is_tire_changed" BOOLEAN DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "repair_requests_pkey" PRIMARY KEY ("request_id")
);

-- CreateTable
CREATE TABLE "maintenance_alerts" (
    "alert_id" SERIAL NOT NULL,
    "vehicle_id" INTEGER NOT NULL,
    "alert_type" "AlertType" NOT NULL,
    "last_service_mileage" INTEGER NOT NULL,
    "next_service_mileage" INTEGER NOT NULL,
    "is_resolved" BOOLEAN NOT NULL DEFAULT false,
    "remind_count" INTEGER NOT NULL DEFAULT 0,
    "reminded_at" TIMESTAMP(3),

    CONSTRAINT "maintenance_alerts_pkey" PRIMARY KEY ("alert_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_username_key" ON "users"("username");

-- CreateIndex
CREATE UNIQUE INDEX "users_driver_id_key" ON "users"("driver_id");

-- CreateIndex
CREATE UNIQUE INDEX "vehicles_license_plate_key" ON "vehicles"("license_plate");

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_driver_id_fkey" FOREIGN KEY ("driver_id") REFERENCES "drivers"("driver_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "vehicles" ADD CONSTRAINT "vehicles_type_id_fkey" FOREIGN KEY ("type_id") REFERENCES "vehicle_types"("type_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "vehicles" ADD CONSTRAINT "vehicles_driver_id_fkey" FOREIGN KEY ("driver_id") REFERENCES "drivers"("driver_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mileage_logs" ADD CONSTRAINT "mileage_logs_vehicle_id_fkey" FOREIGN KEY ("vehicle_id") REFERENCES "vehicles"("vehicle_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "mileage_logs" ADD CONSTRAINT "mileage_logs_recorded_by_fkey" FOREIGN KEY ("recorded_by") REFERENCES "drivers"("driver_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "repair_requests" ADD CONSTRAINT "repair_requests_vehicle_id_fkey" FOREIGN KEY ("vehicle_id") REFERENCES "vehicles"("vehicle_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "repair_requests" ADD CONSTRAINT "repair_requests_driver_id_fkey" FOREIGN KEY ("driver_id") REFERENCES "drivers"("driver_id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "repair_requests" ADD CONSTRAINT "repair_requests_garage_id_fkey" FOREIGN KEY ("garage_id") REFERENCES "garages"("garage_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "maintenance_alerts" ADD CONSTRAINT "maintenance_alerts_vehicle_id_fkey" FOREIGN KEY ("vehicle_id") REFERENCES "vehicles"("vehicle_id") ON DELETE RESTRICT ON UPDATE CASCADE;
