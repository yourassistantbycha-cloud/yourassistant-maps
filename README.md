# yourassistant by Cha — Jasa Google Maps

Repo ini terpisah dari proyek FADE.

| Bagian | File | Alamat |
|---|---|---|
| Landing page (publik) | `docs/index.html` | https://yourassistantbycha-cloud.github.io/yourassistant-maps/ |
| Dashboard klien (wajib login) | `docs/dashboard/index.html` | https://yourassistantbycha-cloud.github.io/yourassistant-maps/dashboard/ |
| Struktur database | `supabase/schema.sql` | dijalankan di Supabase |

## Menyambungkan dashboard ke Supabase (sekali saja)
1. Supabase → **SQL Editor** → tempel isi `supabase/schema.sql` → **Run**.
2. **Authentication → Sign In / Providers**: matikan *Allow new users to sign up* (supaya orang lain tidak bisa daftar).
3. **Authentication → Users → Add user**: buat akun login dashboard (email + kata sandi kuat, centang *Auto Confirm*).
4. **Project Settings → API**: salin *Project URL* dan *anon / publishable key*, lalu isi `SUPABASE_URL` dan `SUPABASE_KEY` di `docs/dashboard/index.html`.

Kunci *anon* memang dirancang untuk dipasang di halaman publik. Data tetap terkunci oleh Row Level Security: hanya akun yang login yang bisa membaca dan mengubah datanya sendiri.
**Jangan pernah** memasang kunci `service_role` di file mana pun di repo ini.
