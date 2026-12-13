# Aplikasi Flutter + REST API & FCM Notification (mobile_11)

Aplikasi mobile berbasis Flutter yang terhubung ke Firebase Authentication,
Firebase Cloud Messaging (FCM), dan backend REST API `notification_api`
(Python Flask + MySQL).

`Pertemuan_11`: sinkronisasi user dan
device FCM ke backend, pengelolaan profil mahasiswa, upload foto profil lewat
backend sendiri, Kotak Masuk notifikasi, serta penandaan status sudah dibaca
saat notifikasi dibuka.

## Identitas Mahasiswa

- Nama: Fadhil Hidayattulloh
- NIM: 1124160087
- Program Studi: Teknik Informatika
- Kelas: Software Engineering 2

## Fitur Aplikasi

- **Login & Logout (Firebase Auth)**: login pakai email dan password.
  Setiap request ke backend mengirim header
  `Authorization: Bearer <Firebase ID Token>`. Saat logout, FCM token device
  dihapus dari backend (`DELETE /api/me/devices/<token>`).

- **Sinkronisasi User & Device Otomatis**: setelah login, aplikasi memanggil
  `POST /api/me/login` untuk mendaftarkan atau memperbarui data user di MySQL,
  dan `POST /api/me/devices` untuk mendaftarkan FCM token HP ini. Kalau token
  FCM berubah (`onTokenRefresh`), token baru langsung dikirim lagi ke backend
  selama user masih login.

- **Dashboard & Edit Profil**: menampilkan profil mahasiswa dari MySQL
  (nama, NIM, program studi, angkatan, no. HP, role). Profil bisa diubah lewat
  form edit profil (`GET`/`PUT /api/me`) dengan validasi per kolom dari server.

- **Upload Foto Profil**: foto dipilih dari galeri pakai `image_picker`, lalu
  diupload ke backend sendiri lewat `POST /api/me/photo`. File foto disimpan
  di folder `static/uploads/profile_photos/` di server Flask, dan URL-nya
  disimpan ke kolom `photo_url` di database. Cara ini gratis dan tidak
  memakai Firebase Storage.

- **Kotak Masuk Notifikasi**: daftar riwayat notifikasi dari
  `GET /api/me/notifications`, lengkap dengan badge jumlah notifikasi yang
  belum dibaca di Dashboard. Notifikasi bisa ditandai sudah dibaca satu per
  satu (`PATCH /api/me/notifications/<id>/read`) atau semuanya sekaligus
  (`PATCH /api/me/notifications/read-all`).

- **Push Notification (FCM)**: menerima notifikasi saat aplikasi di
  foreground, background, maupun terminated, termasuk dari topic `kelas`.
  Notifikasi foreground ditampilkan pakai `flutter_local_notifications`, dan
  badge Kotak Masuk langsung diperbarui. Saat notifikasi diklik, aplikasi
  membuka halaman Detail Notifikasi.

## Teknologi

- Flutter & Dart (`http`, `image_picker`, `flutter_local_notifications`)
- Firebase Authentication & Firebase Cloud Messaging
- Backend REST API: Python Flask + MySQL (`notification_api`, Laragon)
- Tunneling publik: ngrok (opsional, untuk akses dari HP fisik)

## Hasil Pengujian (Screenshot)

1. Pengujian Dashboard User
- Endpoint: `GET /api/me`
- Hasil: Setelah login, profil mahasiswa tampil di Dashboard sesuai data
  di database MySQL, dan device FCM otomatis terdaftar ke backend.
- Screenshot: `screenshots/dashboard.png`
  
  ![Dashboard User](screenshots/dashboard.png)

2. Pengujian Kirim Notifikasi dari Web Admin
- Endpoint: `POST /api/notifications`
- Hasil: Notifikasi dikirim dari halaman Web Admin ke user tujuan.
  Response menampilkan `success: true` dengan status pengiriman FCM
  berhasil ke device penerima.
- Screenshot: `screenshots/web-send-notif.png`
  
  ![Kirim Notifikasi dari Web Admin](screenshots/web-send-notif.png)

3. Pengujian Notifikasi Masuk & Dibaca Otomatis di Aplikasi
- Endpoint: `GET /api/me/notifications`,
  `PATCH /api/me/notifications/<id>/read`
- Hasil: Notifikasi yang dikirim dari Web Admin masuk ke aplikasi Flutter.
  Saat notifikasi dibuka, statusnya otomatis berubah menjadi sudah dibaca
  tanpa perlu menekan tombol tandai dibaca secara manual.
- Screenshot: `screenshots/notif.png`
  
  ![Notifikasi Masuk di Aplikasi](screenshots/notif.png)

4. Pengujian Riwayat Notifikasi — Status Dibaca 1/1
- Endpoint: `http://localhost:5000/history`
- Hasil: Di halaman Riwayat Notifikasi, notifikasi berjudul "MASUK GAK?"
  yang dikirim ke `juna@kampus.ac.id` pada 13 Des 2026 pukul 15.40
  menunjukkan Push FCM `1 ok` dan kolom Dibaca `1 / 1`. Artinya notifikasi
  berhasil terkirim ke 1 device dan sudah dibaca oleh 1 penerima, tercatat
  otomatis setelah notifikasi dibuka di aplikasi.
- Screenshot: `screenshots/web-riwayat.png`

  ![Riwayat Notifikasi](screenshots/web-riwayat.png)

5. Pengujian Daftar Device di Web Admin
- Endpoint: `http://localhost:5000/devices`
- Hasil: Halaman Devices menampilkan 6 device yang terdaftar di Web Admin lengkap dengan pemilik, platform, dan potongan
  `fcm_token` masing-masing device.
- Screenshot: `screenshots/web-device.png`
  
  ![Daftar Device](screenshots/web-device.png)

