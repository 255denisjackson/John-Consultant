# John Loan Consultant

Website for a car-backed loan and vehicle sales agent in Dar es Salaam, Tanzania.

- Single static file: `index.html` (no build step)
- Loan calculator, vehicle catalog with auto-generated pictures, owner panel, WhatsApp application form
- SEO metadata and JSON-LD included

## Before going live
- Replace `https://www.example.com/` (canonical URL) in `index.html`
- Vehicles added in the owner panel are saved in the browser only; connect a database and real login later

## Deploy
Enable GitHub Pages (Settings > Pages > Deploy from branch `main`, root).

## Database (Supabase)
Connected to project `zjbeullwxiphfhxoezoa` (tables `vehicles`, `leads`, `owners`; storage buckets `vehicle-photos`, `lead-photos`).
Only emails listed in `public.owners` can add, edit or delete vehicles and read applications.

First admin (already set up in the database): open the site, click "Owner login", then "First time? Create admin", enter an email, a password (8+ characters) and the one-time setup code. That email becomes the only admin, and the setup code stops working.

Other way to add an owner:
1. Supabase dashboard > Authentication > Users > Add user (email + password).
2. SQL Editor: `insert into public.owners (email) values ('your@email.com');`
3. On the site, click "Owner login" in the footer and sign in.

Also turn OFF "Allow new users to sign up" under Authentication settings.
