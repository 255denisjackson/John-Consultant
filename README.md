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

## Database setup (Supabase)
1. Supabase > SQL Editor > run everything in `supabase.sql`.
2. Authentication > Sign In / Providers: turn OFF "Allow new users to sign up".
3. Authentication > Users > Add user: create the owner email and password.
4. Project Settings > API: copy the Project URL and the anon public key.
5. In `index.html`, paste them into `SUPABASE_URL` and `SUPABASE_KEY`.
6. Open the site, click "Owner login" in the footer, log in, and add vehicles with photos.

Applications are saved in the `leads` table (photos in the `lead-photos` bucket) and the photo link is added to the WhatsApp message.
