-- ============================================================================
-- Supabase Schema for Agrawal Client, Vendor & Invoice Management System
-- ============================================================================
-- Copy and paste this complete script into your Supabase SQL Editor and click RUN.

-- 1. Master Company Settings
create table if not exists company_settings (
  id int primary key default 1,
  company_name text not null default 'Agrawal Stationery & Printers',
  tagline text default 'शासकीय आर्डर सप्लायर्स',
  full_address text default 'कन्हैया हजारी का बाड़ा माधवगंज, विदिशा (म.प्र.) 464001',
  mobile_number text default '94065 50160',
  gstin text default '23AHUPA8808P1ZQ',
  header_logo_url text default '',
  predefined_units text default 'Nos, Pcs, Box, Kg, Pkt, Bundle, Set, Roll, Mtr',
  default_gst_rate numeric default 18,
  payment_modes text default 'Cash, UPI, Bank Transfer, Cheque, RTGS/NEFT',
  bank_name text default 'BANK OF BARODA',
  account_no text default '31370500002933',
  ifsc_branch text default 'VIDISHA & BARB0VIDISH',
  updated_at timestamptz default timezone('utc'::text, now())
);

-- Insert initial record if not exists
insert into company_settings (id, company_name, tagline, full_address, mobile_number, gstin, bank_name, account_no, ifsc_branch)
values (
  1, 
  'Agrawal Stationery & Printers', 
  'शासकीय आर्डर सप्लायर्स', 
  'कन्हैया हजारी का बाड़ा माधवगंज, विदिशा (म.प्र.) 464001', 
  '94065 50160', 
  '23AHUPA8808P1ZQ', 
  'BANK OF BARODA', 
  '31370500002933', 
  'VIDISHA & BARB0VIDISH'
)
on conflict (id) do nothing;

-- 2. Clients Table (Dedicated)
create table if not exists clients (
  id text primary key,
  name text not null,
  keyword text not null,
  contact_person text default '',
  mobile text default '',
  email text default '',
  gstin text default '',
  billing_address text default '',
  notes text default '',
  is_archived boolean default false,
  created_at timestamptz default timezone('utc'::text, now())
);

-- 3. Vendors Table (Dedicated)
create table if not exists vendors (
  id text primary key,
  name text not null,
  keyword text not null,
  contact_person text default '',
  mobile text default '',
  email text default '',
  gstin text default '',
  billing_address text default '',
  notes text default '',
  is_archived boolean default false,
  created_at timestamptz default timezone('utc'::text, now())
);

-- 4. Client Invoices Table (Dedicated)
create table if not exists client_invoices (
  id text primary key,
  invoice_no text not null,
  invoice_date date not null,
  order_no text default '',
  order_date date,
  due_date date,
  client_id text references clients(id) on delete set null,
  party_name text not null,
  party_keyword text default '',
  party_mobile text default '',
  party_gstin text default '',
  party_address text default '',
  items jsonb not null default '[]'::jsonb,
  total_qty numeric default 0,
  taxable_amount numeric default 0,
  cgst_amount numeric default 0,
  sgst_amount numeric default 0,
  grand_total numeric default 0,
  amount_in_words text default '',
  payment_status text default 'unpaid', -- 'unpaid', 'partially_paid', 'paid'
  paid_amount numeric default 0,
  notes text default '',
  created_at timestamptz default timezone('utc'::text, now())
);

-- 5. Vendor Invoices Table (Dedicated)
create table if not exists vendor_invoices (
  id text primary key,
  invoice_no text not null,
  invoice_date date not null,
  order_no text default '',
  order_date date,
  due_date date,
  vendor_id text references vendors(id) on delete set null,
  party_name text not null,
  party_keyword text default '',
  party_mobile text default '',
  party_gstin text default '',
  party_address text default '',
  items jsonb not null default '[]'::jsonb,
  total_qty numeric default 0,
  taxable_amount numeric default 0,
  cgst_amount numeric default 0,
  sgst_amount numeric default 0,
  grand_total numeric default 0,
  amount_in_words text default '',
  payment_status text default 'unpaid', -- 'unpaid', 'partially_paid', 'paid'
  paid_amount numeric default 0,
  notes text default '',
  created_at timestamptz default timezone('utc'::text, now())
);

-- 6. Client Payments Table (Dedicated)
create table if not exists client_payments (
  id text primary key,
  client_id text references clients(id) on delete cascade,
  invoice_id text references client_invoices(id) on delete set null,
  payment_date date not null,
  amount numeric not null default 0,
  payment_mode text default 'Cash',
  payment_type text default 'against_bills', -- 'against_bills', 'advance', 'return', 'no_bill'
  allocations jsonb default '[]'::jsonb,
  reference_no text default '',
  notes text default '',
  created_at timestamptz default timezone('utc'::text, now())
);
alter table client_payments add column if not exists payment_type text default 'against_bills';
alter table client_payments add column if not exists allocations jsonb default '[]'::jsonb;

-- 7. Vendor Payments Table (Dedicated)
create table if not exists vendor_payments (
  id text primary key,
  vendor_id text references vendors(id) on delete cascade,
  invoice_id text references vendor_invoices(id) on delete set null,
  payment_date date not null,
  amount numeric not null default 0,
  payment_mode text default 'Cash',
  payment_type text default 'against_bills', -- 'against_bills', 'advance', 'return', 'no_bill'
  allocations jsonb default '[]'::jsonb,
  reference_no text default '',
  notes text default '',
  created_at timestamptz default timezone('utc'::text, now())
);
alter table vendor_payments add column if not exists payment_type text default 'against_bills';
alter table vendor_payments add column if not exists allocations jsonb default '[]'::jsonb;

-- Enable Row Level Security (RLS) on all tables
alter table company_settings enable row level security;
alter table clients enable row level security;
alter table vendors enable row level security;
alter table client_invoices enable row level security;
alter table vendor_invoices enable row level security;
alter table client_payments enable row level security;
alter table vendor_payments enable row level security;

-- Policies: Allow public read and write (for web client with anon public key)
drop policy if exists "Allow public all company_settings" on company_settings;
create policy "Allow public all company_settings" on company_settings for all using (true) with check (true);

drop policy if exists "Allow public all clients" on clients;
create policy "Allow public all clients" on clients for all using (true) with check (true);

drop policy if exists "Allow public all vendors" on vendors;
create policy "Allow public all vendors" on vendors for all using (true) with check (true);

drop policy if exists "Allow public all client_invoices" on client_invoices;
create policy "Allow public all client_invoices" on client_invoices for all using (true) with check (true);

drop policy if exists "Allow public all vendor_invoices" on vendor_invoices;
create policy "Allow public all vendor_invoices" on vendor_invoices for all using (true) with check (true);

drop policy if exists "Allow public all client_payments" on client_payments;
create policy "Allow public all client_payments" on client_payments for all using (true) with check (true);

drop policy if exists "Allow public all vendor_payments" on vendor_payments;
create policy "Allow public all vendor_payments" on vendor_payments for all using (true) with check (true);
