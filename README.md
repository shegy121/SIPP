# PatientCare Information System

Prototype akademik sistem informasi pelayanan pasien rawat jalan untuk Rumah Sakit X (objek simulasi), berdasarkan Proposal Project Kelompok 3.

## Menjalankan
Buka `index.html` langsung di browser. Tidak perlu memasang Flutter, Android Studio, Node.js, atau database untuk demo ini.

## Fitur prototype
- Dashboard ringkasan administrasi.
- Data pasien dummy: tambah, edit, hapus, dan pencarian.
- Pendaftaran rawat jalan dan pembuatan nomor antrean.
- Daftar antrean dan perubahan status: Menunggu → Terverifikasi → Selesai.
- Informasi poli dan jadwal dokter simulasi.
- Laporan administrasi dan ekspor CSV.
- Pemilih peran tampilan: Admin, Petugas Pendaftaran, Dokter, Pasien.

## Batasan
- Data disimpan di localStorage browser yang sedang digunakan; belum ada server/database bersama, sinkronisasi perangkat, autentikasi sungguhan, atau kontrol akses keamanan produksi.
- Semua identitas, kunjungan, jadwal, dan nomor yang ditampilkan adalah data dummy.
- Bukan SIMRS atau rekam medis elektronik. Tidak menangani diagnosis, resep, pembayaran, klaim, laboratorium, radiologi, atau integrasi rekam medis nasional.
- Belum layak digunakan untuk pelayanan rumah sakit nyata tanpa backend, pengamanan, audit, backup, validasi kebutuhan, dan persetujuan pihak berwenang.

## Deploy
Workflow GitHub Pages ada di `.github/workflows/deploy.yml`. Atur **Settings → Pages → Build and deployment → Source: GitHub Actions** jika repository belum mengaktifkan Pages. Setelah workflow berhasil, alamat situs muncul di Settings → Pages.
