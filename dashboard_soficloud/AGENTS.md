# AGENTS.md — Dashboard SOFICloud

Folder ini adalah sumber utama (**source of truth**) untuk `dashboard_soficloud/` di repository GitHub:
- **Repo**: `https://github.com/aliefibnu/school-assignments-archive`
- **Branch**: `main`
- **Subfolder**: `dashboard_soficloud/`
- **Sparse clone lokal**: `../.school-assignments-archive`

## Aturan Sinkronisasi
1. Isi `dashboard_soficloud/` di GitHub harus **100% sama** dengan folder ini (file yang dihapus di lokal juga harus ikut terhapus di GitHub).
2. **`project/KONSEP REDESIGN SOFICLOUD.fig`** dikecualikan lewat `.gitignore` (ukuran > 100 MB, batas GitHub).
3. Jangan menyentuh folder lain di luar `dashboard_soficloud/` pada repo `school-assignments-archive`.

## Cara Commit & Push Cepat
Jalankan langsung dari folder ini:
```bash
./sync.sh "pesan commit singkat"
```
Jika tidak diberi argumen, pesan commit otomatis memakai `chore(dashboard_soficloud): sync updates YYYY-MM-DD`.
