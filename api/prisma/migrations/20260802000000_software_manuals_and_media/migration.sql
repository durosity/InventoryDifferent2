-- Migration: software manuals/documents (PDF attachments), plus Language,
-- Edition, and a separate "Original Media" flag (distinct from the existing
-- "Has Original Manuals" boolean) for software items. Prompted by
-- https://github.com/wottle/InventoryDifferent2/issues/89

ALTER TABLE "Device"
  ADD COLUMN IF NOT EXISTS "language" TEXT,
  ADD COLUMN IF NOT EXISTS "edition" TEXT,
  ADD COLUMN IF NOT EXISTS "hasOriginalMedia" BOOLEAN NOT NULL DEFAULT false;

CREATE TABLE IF NOT EXISTS "Document" (
  "id" SERIAL PRIMARY KEY,
  "deviceId" INTEGER NOT NULL,
  "path" TEXT NOT NULL,
  "originalFilename" TEXT,
  "label" TEXT,
  "uploadedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT "Document_deviceId_fkey" FOREIGN KEY ("deviceId") REFERENCES "Device"("id") ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE INDEX IF NOT EXISTS "Document_deviceId_idx" ON "Document"("deviceId");
