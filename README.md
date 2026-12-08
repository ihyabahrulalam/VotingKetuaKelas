# Voting Ketua Kelas Berbasis Blockchain

**Smart Contract Pemungutan Suara Digital menggunakan Solidity dan Remix IDE**

Proyek ini merupakan simulasi sistem pemilihan ketua kelas berbasis blockchain. Smart contract memungkinkan pemilik kontrak mendaftarkan kandidat, membuka dan menutup pemungutan suara, serta mencatat suara dari alamat wallet pemilih. Setiap alamat wallet hanya dapat memberikan satu suara dalam satu kali pemilihan pada deployment kontrak yang sama.

> **Catatan penggunaan:** Proyek ini dibuat untuk pembelajaran dan demonstrasi menggunakan Remix VM. Remix VM merupakan lingkungan simulasi lokal, bukan jaringan produksi Ethereum. Sistem ini belum menyediakan aplikasi web terpisah dan interaksi dilakukan melalui panel Remix IDE.

## Anggota Kelompok

| Keterangan | Data |
|---|---|
| Nama | Ihya Bahrul Alam |
| NIM | 6623600078 |
| Nama | Dwi Ramadhani Prasetyo |
| NIM | 6623600079 |
| Proyek | Voting Ketua Kelas Berbasis Blockchain |

## Latar Belakang

Pemilihan ketua kelas umumnya dilakukan secara langsung atau melalui pencatatan suara secara manual. Cara tersebut relatif mudah dilakukan, tetapi proses pencatatan dan penghitungan suara tetap membutuhkan ketelitian. Kesalahan pencatatan, perubahan hasil yang tidak terdokumentasi, atau penghitungan ulang dapat menimbulkan keraguan terhadap hasil pemilihan.

Proyek ini menerapkan smart contract untuk mencatat proses pemungutan suara pada blockchain. Data kandidat, jumlah suara, status pemilihan, dan alamat wallet yang telah memilih dikelola oleh kontrak. Setiap pemanggilan fungsi yang mengubah data diproses sebagai transaksi, sedangkan data hasil pemilihan dapat dibaca melalui fungsi `view`.

Blockchain digunakan sebagai media pencatatan transaksi yang dapat ditelusuri pada lingkungan jaringan yang digunakan. Pada proyek ini, Remix VM hanya digunakan untuk simulasi dan pembelajaran. Implementasi ini tidak dimaksudkan sebagai sistem pemilihan umum atau pemilihan yang membutuhkan kerahasiaan suara dan verifikasi identitas pemilih.

## Tujuan

1. Menerapkan smart contract sederhana menggunakan bahasa Solidity.
2. Membuat mekanisme pendaftaran kandidat oleh pemilik kontrak.
3. Mengelola pembukaan dan penutupan pemungutan suara.
4. Membatasi setiap alamat wallet agar hanya dapat memberikan satu suara dalam satu deployment kontrak.
5. Mencatat dan menampilkan jumlah suara yang diperoleh setiap kandidat.
6. Menguji perilaku fungsi smart contract melalui Remix IDE.

## Fitur Utama

- **Pengelolaan kandidat:** owner dapat menambahkan kandidat sebelum pemungutan suara dimulai.
- **Pembukaan voting:** owner dapat membuka pemungutan suara setelah sekurang-kurangnya dua kandidat terdaftar.
- **Pemberian suara:** setiap alamat wallet dapat memilih satu kandidat ketika voting sedang dibuka.
- **Pencegahan suara ganda:** alamat wallet yang sudah memilih tidak dapat memberikan suara lagi pada deployment yang sama.
- **Penutupan voting:** owner dapat menutup pemungutan suara.
- **Informasi kandidat:** pengguna dapat membaca nama dan jumlah suara setiap kandidat.
- **Rekap suara:** kontrak menyimpan jumlah seluruh suara yang masuk.
- **Pemeriksaan status pemilih:** fungsi `hasVoted(address)` dapat digunakan untuk memeriksa apakah suatu alamat sudah memberikan suara.
- **Pencatatan aktivitas:** event disediakan untuk penambahan kandidat, pembukaan voting, pemberian suara, dan penutupan voting.

## Teknologi

| Komponen | Teknologi | Kegunaan |
|---|---|---|
| Smart contract | Solidity 0.8.24 | Menulis aturan dan fungsi pemungutan suara |
| IDE dan antarmuka pengujian | Remix IDE | Menulis, compile, deploy, dan berinteraksi dengan kontrak |
| Lingkungan blockchain | Remix VM | Simulasi transaksi dan akun wallet |
| Identitas pemilih pada simulasi | Ethereum account | Membedakan alamat yang memberikan suara |
| Repositori | GitHub | Menyimpan source code dan dokumentasi proyek |

## Arsitektur Sistem

Smart contract `VotingKetuaKelas` menjadi pusat pengelolaan data dan aturan pemilihan. Owner mendaftarkan kandidat dan mengatur status pemungutan suara. Pemilih berinteraksi menggunakan alamat wallet masing-masing untuk memberikan suara. Kontrak memeriksa status voting, status pemilih, dan indeks kandidat sebelum menyimpan suara.

```mermaid
flowchart TD
    A[Owner / Account deployer] --> B[Tambah kandidat]
    B --> C[Mulai voting]
    C --> D[Smart Contract VotingKetuaKelas]
    E[Pemilih / Wallet] --> F[Pilih kandidat]
    F --> D
    D --> G{Validasi}
    G -->|Voting terbuka, belum memilih, indeks valid| H[Catat suara]
    G -->|Tidak memenuhi syarat| I[Transaksi ditolak]
    H --> J[Perbarui voteCount dan totalVotes]
    J --> K[Baca hasil pemilihan]
    A --> L[Tutup voting]
    L --> D
```

Data kandidat dan jumlah suara disimpan di dalam state smart contract. Pemetaan `hasVoted` menyimpan penanda apakah suatu alamat wallet sudah memilih. Ketika pemilih berhasil memberikan suara, nilai penanda diubah menjadi `true`, jumlah suara kandidat bertambah satu, dan `totalVotes` juga bertambah satu.

## Aktor dan Hak Akses

| Aktor | Hak akses |
|---|---|
| Owner | Menambahkan kandidat, membuka voting, menutup voting, dan membaca data kontrak. Owner adalah alamat yang melakukan deployment. |
| Pemilih | Memberikan satu suara selama voting terbuka dan alamat wallet tersebut belum pernah memilih. |
| Pembaca hasil | Membaca jumlah kandidat, nama kandidat, jumlah suara, total suara, dan status alamat melalui fungsi baca yang tersedia. |

Fungsi `vote` tidak dibatasi hanya untuk akun tertentu. Setiap alamat wallet yang dapat berinteraksi dengan kontrak dapat memberikan suara selama memenuhi persyaratan fungsi. Kontrak tidak memiliki daftar pemilih terdaftar atau mekanisme verifikasi identitas seseorang.

## Struktur Smart Contract

Berkas utama: `VotingKetuaKelas.sol`.

### Variabel dan model data

| Variabel / Struktur | Keterangan |
|---|---|
| `owner` | Alamat wallet yang melakukan deployment dan menjadi pemilik kontrak. |
| `votingOpen` | Menunjukkan apakah pemungutan suara sedang dibuka. |
| `votingStarted` | Menunjukkan apakah proses pemungutan suara pernah dimulai. Digunakan untuk mencegah pemilihan dimulai ulang. |
| `totalVotes` | Jumlah seluruh suara yang berhasil masuk. |
| `Candidate` | Struktur data yang berisi `name` dan `voteCount`. |
| `candidates` | Array privat yang menyimpan daftar kandidat. |
| `hasVoted` | Mapping alamat wallet ke status apakah alamat tersebut sudah memilih. |

### Fungsi

| Fungsi | Keterangan | Hak akses |
|---|---|---|
| `addCandidate(string)` | Menambahkan kandidat sebelum voting dimulai. Nama kosong ditolak. | Owner |
| `startVoting()` | Membuka voting apabila minimal dua kandidat sudah terdaftar dan voting belum pernah dimulai. | Owner |
| `vote(uint256)` | Memberikan suara kepada kandidat berdasarkan indeks array. | Semua alamat wallet yang memenuhi syarat |
| `stopVoting()` | Menutup voting yang sedang berlangsung. | Owner |
| `getCandidateCount()` | Mengembalikan jumlah kandidat yang terdaftar. | Publik, fungsi `view` |
| `getCandidate(uint256)` | Mengembalikan nama dan jumlah suara kandidat berdasarkan indeks. | Publik, fungsi `view` |

### Getter otomatis

Karena variabel berikut dideklarasikan sebagai `public`, Solidity menyediakan getter otomatis:

- `owner()` — membaca alamat owner.
- `votingOpen()` — membaca status voting.
- `votingStarted()` — membaca apakah voting pernah dimulai.
- `totalVotes()` — membaca jumlah seluruh suara.
- `hasVoted(address)` — membaca status pemilih untuk alamat tertentu.

### Event

| Event | Kapan dicatat |
|---|---|
| `CandidateAdded(string name)` | Ketika owner menambahkan kandidat. |
| `VotingStarted()` | Ketika owner membuka pemungutan suara. |
| `VoteSubmitted(address voter, uint256 candidateIndex)` | Ketika alamat wallet berhasil memberikan suara. |
| `VotingStopped()` | Ketika owner menutup pemungutan suara. |

Indeks kandidat dimulai dari `0`. Dengan demikian, indeks `0` merujuk kandidat pertama, indeks `1` merujuk kandidat kedua, dan seterusnya.

## Cara Menjalankan di Remix IDE

1. Buka [Remix IDE](https://remix.ethereum.org/).
2. Pada File Explorer, buat file bernama `VotingKetuaKelas.sol`.
3. Salin source code dari repository ini ke file tersebut.
4. Buka menu **Solidity Compiler**.
5. Pilih compiler versi `0.8.24`, kemudian klik **Compile VotingKetuaKelas.sol**.
6. Setelah kompilasi berhasil, buka **Deploy & Run Transactions**.
7. Pilih environment **Remix VM**.
8. Pilih kontrak `VotingKetuaKelas`, lalu klik **Deploy**.
9. Akun yang digunakan saat deployment otomatis menjadi `owner`.
10. Pada bagian **Deployed Contracts**, jalankan `addCandidate` untuk mendaftarkan minimal dua kandidat. Pastikan setiap nama hanya dimasukkan satu kali karena kontrak tidak memeriksa nama kandidat duplikat.
11. Jalankan `startVoting` menggunakan akun owner.
12. Ganti akun Remix VM untuk melakukan pemilihan. Masukkan indeks kandidat pada fungsi `vote` dan klik **Transact**.
13. Periksa hasil menggunakan `totalVotes`, `getCandidateCount`, dan `getCandidate(index)`.
14. Setelah pemungutan suara selesai, kembalikan akun ke owner dan jalankan `stopVoting`.

## Contoh Demonstrasi

Contoh berikut merupakan skenario demonstrasi, bukan angka yang ditetapkan oleh kontrak. Gunakan deployment baru atau kondisi awal yang sesuai agar urutan pengujian dapat diikuti dari awal.

1. Account 1 melakukan deployment dan menjadi owner.
2. Owner memanggil `addCandidate("Andi")`.
3. Owner memanggil `addCandidate("Budi")`.
4. Owner memanggil `startVoting()`.
5. Account 2 memanggil `vote(0)` untuk memilih Andi.
6. Account 3 memanggil `vote(1)` untuk memilih Budi.
7. Account 4 memanggil `vote(0)` untuk memilih Andi.
8. Baca `getCandidate(0)`, `getCandidate(1)`, dan `totalVotes()`.
9. Owner memanggil `stopVoting()`.

Target hasil untuk skenario contoh tersebut:

| Kandidat | Indeks | Target jumlah suara |
|---|---:|---:|
| Andi | 0 | 2 |
| Budi | 1 | 1 |
| **Total suara** | — | **3** |

## Rencana Pengujian

Tabel ini berisi skenario pengujian dan hasil yang diharapkan. Hasil aktual perlu dibuktikan dengan transaksi dan screenshot dari Remix IDE.

| No. | Skenario | Hasil yang diharapkan |
|---:|---|---|
| 1 | Compile kontrak menggunakan Solidity 0.8.24 | Kompilasi berhasil tanpa error. |
| 2 | Deploy kontrak melalui Remix VM | Deployment berhasil dan akun deployer menjadi owner. |
| 3 | Owner menambahkan kandidat dengan nama tidak kosong | Kandidat berhasil ditambahkan. |
| 4 | Owner menambahkan nama kandidat kosong | Transaksi ditolak dengan pesan `Nama tidak boleh kosong`. |
| 5 | Akun selain owner menjalankan `addCandidate` | Transaksi ditolak dengan pesan `Hanya owner yang boleh`. |
| 6 | Owner memulai voting sebelum ada dua kandidat | Transaksi ditolak dengan pesan `Minimal harus ada 2 kandidat`. |
| 7 | Owner memulai voting setelah minimal dua kandidat terdaftar | Voting berhasil dibuka. |
| 8 | Pemilih memberikan suara dengan indeks kandidat yang valid ketika voting terbuka | Suara berhasil dicatat dan jumlah suara bertambah. |
| 9 | Alamat wallet yang sama mencoba memilih lagi ketika voting masih terbuka | Transaksi ditolak dengan pesan `Anda sudah memberikan suara`. |
| 10 | Pemilih memasukkan indeks kandidat di luar jumlah kandidat | Transaksi ditolak dengan pesan `Kandidat tidak ditemukan`. |
| 11 | Alamat yang belum memilih mencoba memilih sebelum voting dibuka | Transaksi ditolak karena voting belum dibuka. |
| 12 | Owner menutup voting ketika voting sedang terbuka | Voting berhasil ditutup. |
| 13 | Alamat yang belum pernah memilih mencoba memilih setelah voting ditutup | Transaksi ditolak dengan pesan `Voting belum dibuka atau sudah ditutup`. |
| 14 | Akun selain owner mencoba menjalankan `stopVoting` | Transaksi ditolak dengan pesan `Hanya owner yang boleh`. |
| 15 | Membaca `totalVotes`, `getCandidateCount`, dan `getCandidate(index)` | Nilai yang dikembalikan sesuai dengan transaksi suara yang berhasil. |
| 16 | Memanggil `hasVoted(address)` untuk alamat yang sudah memilih | Hasil `true`. |
| 17 | Memanggil `hasVoted(address)` untuk alamat yang belum memilih | Hasil `false`. |
| 18 | Owner mencoba memulai voting kembali setelah voting pernah dimulai | Transaksi ditolak karena voting hanya dapat dimulai satu kali per deployment. |

**Catatan khusus pengujian suara ganda:** pengujian harus dilakukan saat `votingOpen` masih bernilai `true`. Jika voting sudah ditutup, percobaan memilih akan lebih dahulu ditolak oleh pemeriksaan status voting, sehingga belum membuktikan pemeriksaan suara ganda. Setelah satu alamat berhasil memilih, gunakan alamat yang sama untuk memanggil `vote` sekali lagi sebelum owner menjalankan `stopVoting`.

## Analisis Keamanan dan Batasan

| Risiko / Batasan | Penanganan dalam kontrak | Keterbatasan |
|---|---|---|
| Pemilih memberikan suara lebih dari satu kali dari alamat yang sama | Mapping `hasVoted` dan pemeriksaan sebelum pencatatan suara. | Pembatasan hanya berlaku per alamat wallet, bukan per orang. Seseorang dapat menggunakan beberapa wallet. |
| Akun bukan owner mengelola kandidat atau menutup voting | Modifier `onlyOwner`. | Keamanan pengelolaan bergantung pada keamanan akun owner. |
| Voting dilakukan sebelum dibuka atau setelah ditutup | Pemeriksaan `votingOpen` pada fungsi `vote`. | Status voting dikelola oleh satu owner. |
| Indeks kandidat tidak valid | Pemeriksaan batas indeks terhadap jumlah kandidat. | Kontrak tidak menyediakan mekanisme untuk mengubah atau menghapus kandidat. |
| Nama kandidat yang sama dimasukkan lebih dari sekali | Tidak ada validasi duplikasi nama pada versi kontrak ini. | Owner harus memastikan nama kandidat tidak dimasukkan berulang. |
| Kandidat ditambahkan setelah pemilihan dimulai | Pemeriksaan `votingStarted` pada `addCandidate`. | Daftar kandidat tidak dapat diubah setelah voting dimulai. |
| Voting perlu diulang | Tidak dapat dimulai kembali setelah `votingStarted` menjadi `true`. | Untuk pemilihan baru, deploy kontrak baru. |
| Kerahasiaan pilihan | Tidak disediakan mekanisme enkripsi atau penyembunyian pilihan. | Event `VoteSubmitted` mencatat alamat pemilih dan indeks kandidat; sistem ini bukan secret ballot. |
| Validitas identitas pemilih | Alamat wallet dipakai sebagai identitas teknis pemilih. | Tidak ada verifikasi bahwa satu wallet mewakili satu orang yang berhak memilih. |
| Ketersediaan dan biaya transaksi | Simulasi memakai Remix VM. | Perilaku dan biaya pada jaringan publik dapat berbeda dari simulasi lokal. |

## Struktur Repositori

```text
VotingKetuaKelas/
├── VotingKetuaKelas.sol
├── README.md
└── screenshots/
    └── README.txt
```

Folder `screenshots/` disediakan untuk menyimpan bukti pengujian. Contoh dokumentasi yang dapat ditambahkan:

```text
screenshots/
├── 01-compile-berhasil.png
├── 02-deploy-kontrak.png
├── 03-kandidat-terdaftar.png
├── 04-voting-dibuka.png
├── 05-transaksi-pemilihan.png
├── 06-hasil-voting.png
├── 07-uji-suara-ganda-ditolak.png
└── 08-voting-ditutup.png
```

Nama file tersebut merupakan rekomendasi penamaan. Ganti atau lengkapi dengan screenshot hasil pengujian yang benar-benar dilakukan sebelum repository dipublikasikan.

## Status Proyek

- Source code smart contract tersedia pada `VotingKetuaKelas.sol`.
- Kontrak ditujukan untuk dikompilasi dan diuji menggunakan Solidity 0.8.24 pada Remix IDE.
- Demonstrasi menggunakan Remix VM, bukan deployment pada jaringan Ethereum publik.
- README ini mendokumentasikan fungsi, alur penggunaan, skenario pengujian, serta keterbatasan kontrak.
- Bukti hasil pengujian aktual, seperti screenshot, alamat deployment, receipt transaksi, dan informasi jaringan, perlu disimpan pada repository sesuai kebutuhan pengumpulan.
- Proyek ini belum menyediakan frontend terpisah, pengujian otomatis, verifikasi identitas pemilih, maupun audit keamanan profesional.

## Referensi dan Atribusi

- [Dokumentasi Solidity](https://docs.soliditylang.org/), khususnya sintaks Solidity versi 0.8.x.
- [Remix IDE](https://remix.ethereum.org/), sebagai lingkungan pengembangan dan pengujian smart contract.
- Source code menggunakan lisensi MIT sesuai deklarasi SPDX pada berkas Solidity.
- Proyek disusun untuk tujuan pembelajaran. Penyusun perlu memahami, memeriksa, menguji, dan menjelaskan kembali kode serta hasil implementasinya.

## Lisensi

Source code pada repository ini menggunakan **MIT License**. Lihat deklarasi SPDX pada bagian awal `VotingKetuaKelas.sol`.
