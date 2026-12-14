# Agrawal — Client, Vendor & Invoice Management System

A production-grade, minimalist web application built with **Pure HTML, CSS, and Vanilla JavaScript** (Zero build tools, Zero npm, Zero dependencies) following the **Awesomic Zinc Editorial Design System** (`DESIGN.md`) and integrated with **Supabase**.

---

## 🌟 Key Architecture & Features

### 1. Main Navigation & 5 Primary Tabs
1. **Client Dashboard (Invoices & Vouchers)**:
   - Top Action: **"+ Create Client Invoice"** (opens Skeuomorphic Digital Paper Builder).
   - 4 Metric cards: Total Invoiced Sales, Total Collections, Pending Due, Total Invoices.
   - Advanced invoice search and filter pills (`All`, `Unpaid`, `Partial`, `Paid`).
   - Actions per invoice: Edit, Track Payment Status, Print A4 Bill, Duplicate.
2. **Client Management**:
   - Client Directory with search by keyword, name, mobile, and GSTIN.
   - Computed Outstanding balances.
   - Add/Edit profile modal.
   - **Dedicated Ledger Button** ➔ Opens full-page customer ledger statement and transaction history.
3. **Home / Central Financial Analytics Command Center**:
   - Executive KPIs: Gross Revenue, Procurement Spend, Net Operating Margin %, Realized Cash Collections, Pending Receivables/Payables, and Net GST Position.
   - Dynamic Time Horizon Filters: `All Time`, `This FY`, `Last 6 Months`, `This Month`, and `Custom Range` with Date Pickers.
   - Revenue, Spend & Profit Trajectory (Bar + Line chart via Chart.js).
   - Receivables Health & Aging (Interactive Donut with central settlement rate %).
   - Realized Cash Flow Velocity (Client Collections vs Vendor Outflows).
   - GST Tax Position Matrix (Output CGST/SGST vs Input Tax Credit offset gauge).
   - Top 5 Revenue Clients & Top 5 Vendor Spend ranked visual meters.
4. **Vendor Management**:
   - Mirrors Client Management specifically for suppliers and procurement.
   - Vendor Directory with search, Add/Edit modal, and **Dedicated Ledger View**.
5. **Vendor Dashboard (Invoices & Analytics)**:
   - Top Action: **"+ Create Vendor Invoice"** (opens Skeuomorphic Digital Paper Builder).
   - 4 Metric cards: Total Procurement Cost, Total Paid Out, Pending Payables, Total Bills.
   - Filterable data table and payment tracking.
6. **Global Master Settings (⚙️ Gear Icon)**:
   - Configures Company Name, Tagline, Address, Mobile, GSTIN.
   - Custom Header Logo/Banner upload (base64 image preview).
   - Predefined Units, Default GST %, Payment Modes.
   - Bank Details (Bank Name, A/c No, Branch & IFSC Code).

---

## 🧾 Skeuomorphic Digital Paper Invoice Builder

- **Authentic Paper Texture & Proportion**: Styled to replicate traditional Indian offline vouchers and bill-books.
- **Header**: Hindi tagline badge (`शासकीय आर्डर सप्लायर्स`), GSTIN badge, bold company title (`Agrawal Stationery & Printers`), address, or custom uploaded banner image.
- **Autofill & Autocomplete**: Search party by name or keyword to instantly fill party name, address, mobile, and GSTIN.
- **Live Calculations**: Automatic row computations (`Amount = Qty * Rate`, CGST, SGST, Line Total) and grand total.
- **Indian Number to Words**: Real-time conversion of grand total into formal words (e.g., `Twelve Thousand Four Hundred Fifty Rupees Only`).
- **Bank Stamp & Signatory**: Embeds company bank details and authorized signatory area directly on the invoice.
- **A4 Clean Printing**: Built-in `@media print` rules hide all screen buttons and navbars to output a clean, physical A4 bill or PDF.

---

## 🗄️ Supabase Cloud Database Setup (1-Click)

To connect Supabase:
1. Log in to your free account at [supabase.com](https://supabase.com).
2. Open your project, click **SQL Editor** on the left menu, and click **+ New Query**.
3. Copy the entire contents of [`supabase_schema.sql`](file:///d:/agrawal/supabase_schema.sql) and paste it into the editor.
4. Click **Run**.
5. Copy your **Project URL** and **anon public key** from **Project Settings ➔ API**.
6. Open [**`app.js`**](file:///d:/agrawal/app.js) and paste them directly at the top into `SUPABASE_CONFIG`:
   ```javascript
   const SUPABASE_CONFIG = {
     url: 'https://your-project-id.supabase.co',
     key: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
   };
   ```
7. Open the website — the navbar will automatically show **"Cloud Connected"** with a green dot!

---

## 🚀 Running Locally or Deploying

- **Run Locally**: Simply double-click [`index.html`](file:///d:/agrawal/index.html) in your browser!
- **Deploy to GitHub Pages**:
  1. Upload `index.html`, `style.css`, `app.js`, `DESIGN.md`, and `supabase_schema.sql` to your GitHub repo.
  2. In repo Settings ➔ Pages, choose `main` branch and `/` root, then click Save.
- **Deploy to Vercel**:
  1. Import your GitHub repository in Vercel.
  2. Click **Deploy**. Your site will be live instantly!
