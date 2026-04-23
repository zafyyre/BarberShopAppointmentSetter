CREATE TABLE companies(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id UUID,
  name TEXT NOT NULL,
  address TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  email TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE users(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID references companies(id),
  role TEXT NOT NULL DEFAULT 'customer',
  user_name TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  email TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE companies
ADD CONSTRAINT fk_owner_id
FOREIGN KEY (owner_id)
REFERENCES users(id);

CREATE TABLE locations(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID references companies(id) NOT NULL,
  loc_name TEXT NOT NULL,
  address TEXT NOT NULL,
  phone_number TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE location_schedules(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  loc_id UUID references locations(id) NOT NULL,
  open_time TIME NOT NULL,
  close_time TIME NOT NULL,
  day_of_week VARCHAR(10) NOT NULL,
  status VARCHAR(10) NOT NULL
);

CREATE TABLE services(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  company_id UUID references companies(id),
  name TEXT NOT NULL,
  description TEXT,
  duration_minutes INTEGER NOT NULL,
  price NUMERIC(10, 2) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE barbers(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID references users(id),
  bio TEXT,
  photo VARCHAR(500), -- URL to photo? store in supabase storage?
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE barber_locations(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  barber_id UUID references barbers(id),
  loc_id UUID references locations(id),
  is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE barber_schedules(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  barber_id UUID references barbers(id),
  loc_id UUID references locations(id) NOT NULL,
  day_of_week VARCHAR(10) NOT NULL,
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  status VARCHAR(10) NOT NULL
);

CREATE TABLE appointments(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_id UUID references users(id) NOT NULL,
  barber_id UUID references barbers(id) NOT NULL,
  loc_id UUID references locations(id) NOT NULL,
  set_date TIMESTAMPTZ NOT NULL,
  status VARCHAR(20) NOT NULL,
  payment_method VARCHAR(20) NOT NULL DEFAULT 'in_store',
  total_price NUMERIC(10, 2) NOT NULL,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE appointment_services(
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  appointment_id UUID references appointments(id),
  service_id UUID references services(id),
  price_at_booking NUMERIC(10, 2) NOT NULL
);
