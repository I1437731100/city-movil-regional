-- Portela Digital Solutions: disponibilidad comercial sin almacén físico.
-- Ejecutar únicamente tras revisar el esquema D1 real y aplicar el procedimiento de migración aprobado.
ALTER TABLE products ADD COLUMN availability_status TEXT NOT NULL DEFAULT 'pending'
  CHECK (availability_status IN ('available','unavailable','pending'));
ALTER TABLE products ADD COLUMN availability_source TEXT;
ALTER TABLE products ADD COLUMN availability_checked_at TEXT;
ALTER TABLE products ADD COLUMN availability_note TEXT;
CREATE INDEX IF NOT EXISTS idx_products_availability_status
  ON products(availability_status);
