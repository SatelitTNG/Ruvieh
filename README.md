# Ruvieh — setup (sekitar 10 menit)

## 1. Bikin database di Supabase
1. Buka supabase.com → New project (gratis). Kalau kuota gratis lu habis, project SatelitTNG yang lama juga bisa dipakai.
2. Buka **SQL Editor** → New query → paste isi `schema.sql` → **Run**.
3. Buka **Authentication → Sign In / Providers → Email**. Biar daftar lebih gampang, matikan "Confirm email". Kalau dibiarkan nyala, user harus klik link di email dulu.
4. Buka **Project Settings → API**. Salin **Project URL** dan **anon public key** ke `config.js`.

## 2. Online-kan
Paling gampang: buka app.netlify.com/drop, lalu drag folder `ruvieh` ke situ. Lu langsung dapat link https.
(Bisa juga lewat Vercel atau GitHub Pages. Atau suruh Ode: "deploy folder ruvieh ke Vercel".)
Setelah dapat link, masukkan link itu ke Supabase di **Authentication → URL Configuration → Site URL**.

## 3. Pasang di iPhone
Buka link di Safari → Share → **Add to Home Screen**. Ikon Ruvieh akan muncul seperti app biasa.

## Catatan
- Tiap orang daftar pakai email sendiri. Data dilindungi Row Level Security, jadi orang lain (termasuk sesama user) nggak bisa lihat data lu.
- Anon key memang aman ditaruh di `config.js`. Yang JANGAN pernah ditaruh adalah `service_role` key.
- Kalau `config.js` dikosongkan, app tetap jalan di mode lokal (data cuma di HP itu).
- Kurs diambil dari open.er-api.com (gratis, update harian).
- Kalau `index.html` diubah, naikkan versi `C='ruvieh-v1'` di `sw.js` biar HP ngambil versi baru.
