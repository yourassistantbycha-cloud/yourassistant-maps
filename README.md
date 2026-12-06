# yourassistant by Cha — Jasa Google Maps

Repo ini terpisah dari proyek FADE.

| Bagian | Folder | Tayang di |
|---|---|---|
| Landing page (publik) | `docs/` | GitHub Pages: https://yourassistantbycha-cloud.github.io/yourassistant-maps/ |
| Dashboard klien (privat, wajib login) | `dashboard/` + `Dockerfile` | Sumopod (container) |

## Deploy dashboard di Sumopod
1. Buat aplikasi/container baru dari repo ini (pakai `Dockerfile` di root).
2. Port aplikasi: **8090**.
3. Pasang **persistent storage / volume** ke path **`/pb/pb_data`**. Tanpa ini, data klien hilang setiap kali container di-restart.
4. Environment variable:
   - `PB_ADMIN_EMAIL` = email login dashboard
   - `PB_ADMIN_PASSWORD` = kata sandi kuat (min. 10 karakter)
5. Buka alamat aplikasi → login dengan email & sandi di atas. Koleksi data (`clients`, `incidents`, `reports`) dibuat otomatis saat login pertama, hanya bisa diakses admin.
6. Panel admin PocketBase ada di `/_/` (login dengan akun yang sama).

Data klien **tidak** disimpan di repo ini.
