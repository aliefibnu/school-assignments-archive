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

---

## Panduan Styling FigCraft (Wajib Seragam 100% dengan Template)

Acuan utama di `project/DASHBOARD_ALIEF.figcraft` (Page 1):
- **Template Shell**: `Template Dashboard` (id `187`)
- **Standar Komponen & Ikon (mulai seksi 3/4 ke atas)**: `General Ledger - Fixed Asset` (id `3378`), `Purchase Report - Purchase Detail` (id `3768`), `Sales Menu - Sales Quotation` (id `4045`), dan `Process - GL Process` (id `1158`)
- **Standar Modal**: `Modal - Depreciation Schedule` (id `2006`)

### 1. Hierarki & Posisi Seksi
- Setiap modul/nomor ditempatkan dalam **GROUP** bernama `<N>. <NAMA MODUL>` (jarak vertikal antar seksi `+1960 px`, contoh: seksi 4 `y=12800`, 5 `y=14760`, 6 `y=16720`, 7 `y=18680`).
- **Judul Seksi**: duplikasi langsung dari judul seksi sebelumnya (contoh: `6. MODUL PENJUALAN` id `2405`) agar identik (`Inter Extra Bold 414.5024 px`, `lineHeight: 130%`, gradien hijau→kuning, stroke luar `#DF0000 15.229 px`).
- Di dalam grup seksi, bungkus frame dashboard di dalam **subgroup** `<Module> - <Page>` (contoh: `Static Data Inventory - Warehouse`), mulai di `x=247.4`, `y = section_y + 780`.
- Modal diletakkan di sebelah kanan dashboard terkait dengan jarak `80 px` dan sejajar tengah vertikal.

### 2. Palet Warna Resmi
| Peran | Warna |
| --- | --- |
| Surface / Shell / Sidebar / Header / Card / Input | `#FDFDFD` |
| Baris tabel ganjil / background tabel | `#FFFFFF` |
| Baris tabel genap (zebra striping) | `#FAFBFD` |
| Menu aktif / Header tabel | `#EBF2FD` |
| Teks gelap utama (semua label, judul, isi) | `#23244E` (header tabel `#1F2A44`) |
| Avatar profil | `#316ED7` |
| Tombol aksi biru / Pagination aktif / Ikon sort tabel | `#619AEA` |
| Border input & card dalam | `#D7D7D7` opacity `0.84` (`#D7D7D7D6`) |
| Divider header & baris tabel | `#EDEDED` / `#EEF0F3` |
| Border tabel modal / outer modal | `#E4E7EC` / `#E2E8F0` |
| Ikon close modal (`×`) | `#64748B` |

### 3. Tipografi (Hanya `DM Sans`)
Dilarang mencampur `Poppins` atau `Inter` di dalam dashboard/modal (`Inter` hanya untuk judul besar seksi).
- **Dashboard**
  - Brand modul (header kiri) & Judul halaman: `DM Sans Semi Bold (600)`, **`10 px`**, `#23244E`
  - Huruf avatar `A`: `DM Sans Semi Bold (600)`, **`7.5 px`**, `#FDFDFD`
  - Teks menu sidebar, label section/field, header tabel, tombol aksi, footer `Data X - Y of Z`: `DM Sans Extra Bold (800)`, **`8 px`**, `#23244E` (teks tombol biru `#FDFDFD`)
  - Isi input, placeholder (`opacity: 0.45`), teks sel tabel: `DM Sans Regular (400)`, **`8 px`**, `#23244E`
- **Modal**
  - Judul modal: `DM Sans Semi Bold (600)`, **`9.5 px`**, `#23244E`
  - Tombol modal (`Cancel`, `Save`, `OK`, `Add`): `DM Sans Semi Bold (600)`, **`6.8 px`**
  - Label form & header tabel modal: `DM Sans Semi Bold (600)`, **`6.5 px`**
  - Isi input & sel tabel modal: `DM Sans Regular (400)`, **`6.5 px`** (atau `6.2 px` untuk teks tabel padat)

### 4. Ukuran, Radius, Stroke & Shadow Dashboard
- **Frame Utama**: **`676 × 606 px`**, `cornerRadius: 12`, `clip: false`, **`fills: []` (transparan)**.
  - `Shell Background`: `676 × 606`, `#FDFDFD`, `r=12`, shadow `[0, 3] blur 6.3 #00000014` (8%)
- **Sidebar**: `139 × 606`, `pos=(0, 0)`, `#FDFDFD`, `r=[12, 0, 0, 12]`, shadow `[0, 3] blur 15 #00000014`
  - Bungkus item menu di frame `Sidebar Menu` (`pos=(8, 42)`, `fills: []`)
  - Setiap item `Menu - <Nama>`: **`123 × 26 px`**, jarak vertikal **`8 px`** (step `34 px`), `r=6`, shadow `[0, 3] blur 6.3 #00000014`, aktif `#EBF2FD`, non-aktif `#FDFDFD`, teks di `(8, 8)`.
- **Header**: `676 × 30`, `pos=(0, 0)`, `#FDFDFD`, `r=[12, 12, 0, 0]`, shadow `[0, 3] blur 15 #00000014`
  - `Header Divider`: `0.5 × 30` di `(139, 0)`, `#EDEDED`
  - `Module Brand` (`fills: []`): ikon `10×10` + gap `4` + separator `1×9` `#23244E` + gap `4` + nama modul (sesuaikan `x` agar tidak mepet divider `139`)
  - `Page Title`: `(172, 8.5)`
  - `User Profile` (`fills: []`) di `(625, 5.5)`: `Avatar Circle` `19×19` (`r=9.5`, `#316ED7`) + `Chevron Down` (`6×5`, stroke `#23244E`)
- **Card Konten (`Konten`)**: `pos=(155, 46)`, lebar **`511 px`** (tinggi standar `510 px` atau menyesuaikan isi), `#FDFDFD`, `opacity: 1`, `r=8`, shadow `[0, 3] blur 15 #00000014`.
- **Card Dalam / Tabel**: padding horizontal `16 px` (lebar `479 px`), `r=4`, border `#D7D7D7D6 0.5 px inside`.
- **Input / Dropdown / Tombol Toolbar**: `r=2`, border `#D7D7D7D6 0.5 px inside` (untuk field/tombol putih).
- **Radius Resmi Dashboard**: hanya **`12`, `8`, `6`, `4`, `2`** (plus `9.5` untuk avatar, `4.5` untuk ring ikon `+`, dan variasi sudut `[12,0,0,12]`, `[12,12,0,0]`, `[4,4,0,0]`, `[0,0,4,4]`).

### 5. Toolbar, Tombol Ikon & Pagination (Wajib Seragam)
- **Tinggi toolbar**: **`18 px`** (tombol ikon, search input, `Row Display`, pagination semuanya `18 px`).
- **Tombol Ikon Aksi**: **`18 × 18 px`**, fill `#619AEA`, `r=2`, `gap: 4 px`.
- **Ikon di Dalam Tombol** (wajib **tanpa background/fill**, centered sekitar `4.5..13.5 px`):
  - **Add (`+`)**: identik dengan `Fixed Asset` (`3440`) / `Sales Quotation` (`4111`) → `Ring` `9×9` di `(4.5, 4.5)`, `r=4.5`, `fills: []`, stroke `#FDFDFD 0.85 px inside` + `H` `4.4×0.9` di `(6.8, 8.55)` + `V` `0.9×4.4` di `(8.55, 6.8)`.
  - **Import (`→]`)** dan **Export (`[→`)**: wajib dibedakan (1 Import arah masuk ke kotak, 1 Export arah keluar dari kotak), **bukan** dua-duanya Export.
  - **Semua layer `VECTOR`**: wajib **`fills: []`**, **`startCap: "round"`**, **`endCap: "round"`**, **`strokeJoin: "round"`**, **`strokeAlign: "center"`**, `strokeWeight` **`0.85 – 0.95 px`** (`0.75 px` untuk ikon sort tabel).
- **Pagination (`<`, `1`, `>`)**: wajib **minimal persegi (`width >= height`)**, standar **`18 × 18 px`**, `r=2`. Tidak boleh lebih sempit dari tingginya.

### 6. Tabel & Modal
- **Tabel Dashboard**:
  - Outer frame: `r=4`, `clip: true`, border `#D7D7D7D6 0.5 px inside`.
  - Header row: tinggi `26 px`, fill `#EBF2FD`, `r=[4, 4, 0, 0]`, ikon sort `↕` warna **`#619AEA`** dengan jarak `3–6 px` dari teks header.
  - Baris data: tinggi `26–30 px`, zebra striping `#FFFFFF` / `#FAFBFD`, divider bawah `#EEF0F3 0.5 px`.
- **Modal** (acuan `Modal - Depreciation Schedule` id `2006`):
  - Frame utama: `r=8`, `#FDFDFD`, stroke `#E2E8F0 0.6 px inside`, shadow `#0F172A3D` `offset [0, 8]`, `radius 24`, `clip: false`.
  - Header: tinggi `38 px`, judul di `(16, 13)`, tombol close `16×16` di kanan (`X1`/`X2` stroke `#64748B 1.1 px round cap`), divider bawah `#EEF0F3 0.6 px`.
  - Footer: tinggi `42 px`, divider atas `#EEF0F3 0.6 px`, tombol `Cancel` (`#FDFDFD`, border `#D7D7D7D6 0.6 px`) & tombol utama (`Save`/`OK`, `#619AEA`), tinggi **`22 px`**, `r=3`.

### 7. Jebakan Teknis FigCraft (Wajib Dicek Sebelum Selesai)
1. **Default fill `frame` = `#FFFFFF`**: selalu set **`fills: []`** secara eksplisit pada frame utama, `Module Brand`, `User Profile`, `Sidebar Menu`, `Toolbar`, `Modal Header/Body/Footer`, dan wrapper ikon agar tidak muncul kotak putih nyasar.
2. **Default fill `vector` = `#D9D9D9`**: selalu set **`fills: []`** secara eksplisit pada setiap layer `vector` outline.
3. **Koordinat `vector` dengan `path`**: FigCraft menambahkan `minX/minY` dari path ke `x/y` node. Untuk presisi, taruh **`x: 0, y: 0`** lalu tulis koordinat target langsung di dalam SVG `path` (contoh: `M4.8 9.0 L10.8 9.0`).
4. **Verifikasi Wajib**: setelah membuat/mengedit, selalu cek (a) screenshot penuh + zoom toolbar/ikon/header, (b) tidak ada stray `#FFFFFF` fill, (c) tidak ada overflow child, (d) margin ikon simetris di dalam `18×18`, (e) semua font hanya `DM Sans`, dan (f) ingatkan user menekan **`Ctrl+S`** jika penyimpanan MCP ditolak oleh batas folder.
