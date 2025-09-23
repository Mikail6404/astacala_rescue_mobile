**PROTOTIPE APLIKASI PENGELOLAAN TANGGAP BENCANA BERBASIS WEBSITE PADA YAYASAN ASTACALA**

***WEBSITE-BASED DISASTER RESPONSE MANAGEMENT APPLICATION PROTOTYPE FOR ASTACALA FOUNDATION***

**Dokumen ini ditujukan untuk memenuhi persyaratan**

**Mata Kuliah Tugas Akhir**

**Jalur Reguler**

**![](data:image/png;base64...)**

Disusun oleh,

6701223044 – Gibran Raja Aulia Putranami

**PROGRAM STUDI D3 SISTEM INFORMASI**

**FAKULTAS ILMU TERAPAN**

**UNIVERSITAS TELKOM**

**BANDUNG**

**2025**

# LEMBAR PERSEMBAHAN

Maksimal 1 halaman, berisi persembahan, ditulis dengan bahasa Indonesia yang baku.

untuk Abah dan Ambu tercinta

# LEMBAR PENGESAHAN TUGAS AKHIR

**PROTOTIPE APLIKASI PENGELOLAAN TANGGAP BENCANA BERBASIS WEBSITE PADA YAYASAN ASTACALA**

***WEBSITE-BASED DISASTER RESPONSE MANAGEMENT APPLICATION PROTOTYPE FOR ASTACALA FOUNDATION***

Penulis

Gibran Raja Aulia Putranami

NIM 6701223044

![](data:image/png;base64...)

Pembimbing I

Bayu Rima Aditya, S.T., M.T

NIP 14870095![](data:image/png;base64...)

Pembimbing II

Anranur Uwaisy Marchiningrum, S.Kom., M.T.

NIP 12700043

![](data:image/png;base64...)

Ketua Program Studi

Dr. RA Paramita Mayadewi, S.Kom., M.T.

NIP 12700043

![](data:image/png;base64...)

Tanggal Pengesahan: 31 Desember 2024 (tanggal pengumpulan revisi)

# PERNYATAAN

Dengan ini saya menyatakan bahwa:

1. Tugas Akhir ini adalah asli dan belum pernah diajukan untuk mendapatkan gelar akademik (Ahli Madya, Sarjana, Magister dan Doktor), baik di Fakultas Ilmu Terapan Universitas Telkom maupun di perguruan tinggi lainnya;
2. Tugas Akhir ini dikerjakan secara berkelompok, dengan anggota kelompok Gibran Raja Aulia Putranami (6701223044), Muhammad Mikail Gabril (67011223002)
3. karya tulis ini murni gagasan, rumusan, dan penelitian saya sendiri, tanpa bantuan pihak lain, kecuali arahan tim pembimbing atau tim promotor atau penguji;
4. dalam karya tulis ini tidak terdapat cuplikan karya atau pendapat yang telah ditulis atau dipublikasikan orang lain, kecuali secara tertulis dengan jelas dicantumkan sebagai acuan dalam naskah dengan menyebutkan nama pengarang dan dicantumkan dalam daftar pustaka;
5. saya mengijinkan karya tulis ini dipublikasikan oleh Fakultas Ilmu Terapan Universitas Telkom, dengan tetap mencantumkan saya sebagai penulis; dan

Pernyataan ini saya buat dengan sesungguhnya dan apabila pada kemudian hari terdapat penyimpangan dan ketidakbenaran dalam pernyataan ini maka saya bersedia menerima sanksi akademik berupa pencabutan gelar yang telah diperoleh karena karya tulis ini, serta sanksi lainnya sesuai norma yang berlaku di Fakultas Ilmu Terapan Universitas Telkom.

Bandung, 31 Desember 2024 (tanggal sidang atau pengumpulan revisi)

Pembuat pernyataan,

Gibran Raja Aulia Putranami

# KATA PENGANTAR

Paragraf pertama umumnya berisi ucapan syukur. Contoh: Puji syukur penulis panjatkan kehadirat Tuhan yang Maha Esa karena atas kehendak-Nya Tugas Akhir ini dapat terselesaikan tepat waktu. Tidak disarankan untuk menyebutkan judul Tugas Akhir pada kata pengantar sebab dikhawatirkan tidak sinkron dengan penyebutan judul pada cover dan lembar pengesahan.

Paragraf kedua berisi uraian singkat Tugas Akhir. Pada paragraf ke dua dapat disebutkan tentang proses apa yang diangkat menjadi TA, metode apa yang digunakan, tools apa yang digunakan atau deskripsi lainnya.

Paragram ketiga berisi ucapan terima kasih kepada pihak-pihak yang telah membantu penulis dalam menyusun Tugas Akhir, diurutkan mulai dari pihak yang membantu secara langsung dari sisi akademis, sampai pihak yang tidak langsung. Pernyataan terima kasih dapat ditulis dalam bentuk paragraf atau *numbering*. Pihak-pihak yang tidak terkait langsung atau tidak memberikan kontribusi konkret dalam penyusunan Tugas Akhir tidak disarankan untuk dicantumkan.

Paragraf keempat berisi harapan penulis terhadap Tugas Akhir yang disusunnya.

Bandung, 31 Desember 2024 (tanggal sidang atau pengumpulan revisi)

Penulis (tidak perlu menulis nama, cukup kata “penulis”)

# ABSTRAK

Yayasan Astacala sebagai organisasi tanggap bencana memiliki kendala dalam pengelolaan data assessment bencana yang dilaporkan oleh relawan, dikarenakan proses yang dilakukan secara manual melalui media komunikasi seperti WhatsApp yang rawan akan miskomunikasi dan tidak terdokumentasi dengan baik. Berdasarkan permasalahan yang dihadapi oleh organisasi Yayasan Astacala, Tugas Akhir ini bertujuan untuk membangun prototipe aplikasi berbasis website yang membantu pusat kendali dalam mengelola data pelaporan bencana. Metode pengembangan sistem yang digunakan pada Aplikasi Astacala Rescue adalah model SDLC Waterfall yang terdiri dari lima tahapan yaitu perencanaan, analisis sistem, disain, implementasi, dan pengujian. Kebutuhan *tools* yang digunakan dalam pengembangan sistem ini meliputi Visual Studio Code, Laravel, MySQL, XAMPP, Postman, Figma, serta Flutter untuk pengembangan aplikasi mobile Astacala Rescue. Aplikasi ini memiliki beberapa fitur utama, yaitu mengelola data pengguna (relawan dan admin), pengelolaan laporan assessment bencana, verifikasi laporan oleh pusat kendali, serta publikasi informasi bencana yang telah diverifikasi ke dalam aplikasi *mobile* Astacala Rescue. Hasil akhir dari pengerjaan Tugas Akhir ini adalah sebuah prototipe sistem aplikasi tanggap bencana yang dapat meningkatkan efisiensi pusat kendali dalam mengelola data assessment bencana, serta memberikan informasi secara terstruktur, *real-time*, terpusat, dan terdokumentasi dengan baik.

Kata Kunci: Pengembangan, Website, Pusat Kendali, Yayasan Astacala, Mengelola (min. 1 kata, max. 5 kata)

# ABSTRACT

Astacala Foundation as a disaster response organization has problems in managing disaster assessment data reported by volunteers, because the process is carried out manually through communication media such as WhatsApp which is prone to miscommunication and is not well documented. Based on the problems faced by the Astacala Foundation organization, this final assignment aims to build a website-based application prototype that helps the control center in managing disaster reporting data. The system development method used in the Astacala Rescue Application is the Waterfall SDLC model which consists of five stages, namely planning, system analysis, design, implementation and testing. The required tools used in developing this system include Visual Studio Code, Laravel, MySQL, XAMPP, Postman, Figma, and Flutter for developing the Astacala Rescue mobile application. This application has several main features, namely managing user data (volunteers and admin), managing disaster assessment reports, verifying reports by the control center, and publishing verified disaster information into the Astacala Rescue mobile application. The final result of the work on this Final Project is a prototype disaster response application system that can increase the efficiency of the control center in managing disaster assessment data, as well as providing information in a structured, real-time, centralized and well documented manner.

*Keywords: SAP Financial, Information System* (min. 1 word, max. 5 words)

# DAFTAR ISI

Table of Contents

[LEMBAR PERSEMBAHAN 1](#_Toc204076555)

[LEMBAR PENGESAHAN TUGAS AKHIR 2](#_Toc204076556)

[PERNYATAAN 3](#_Toc204076557)

[KATA PENGANTAR 4](#_Toc204076558)

[ABSTRAK 5](#_Toc204076559)

[ABSTRACT 6](#_Toc204076560)

[DAFTAR ISI 7](#_Toc204076561)

[DAFTAR GAMBAR 9](#_Toc204076562)

[DAFTAR TABEL 10](#_Toc204076563)

[DAFTAR LAMPIRAN 11](#_Toc204076564)

[BAB 1 PENDAHULUAN 1](#_Toc204076565)

[1.1 Latar Belakang 1](#_Toc204076566)

[1.2 Rumusan Masalah 2](#_Toc204076567)

[1.3 Tujuan 2](#_Toc204076568)

[1.4 Cakupan Pengerjaan 3](#_Toc204076569)

[1.5 Tahapan Pengerjaan 4](#_Toc204076570)

[1.6 Timeline Pengerjaan Proyek 6](#_Toc204076571)

[BAB 2 PERSYARATAN SISTEM 7](#_Toc204076572)

[2.1 Deskripsi Instansi/Pengguna 7](#_Toc204076573)

[2.2 Gambaran Sistem Saat Ini (atau Produk) 8](#_Toc204076574)

[2.2.1 BPMN Alur Proses Sistem Saat Ini 8](#_Toc204076575)

[2.2.2 BPMN Fitur Utama Proses Pengelolaan Tanggap Bencana Astacala Rescue Usulan 9](#_Toc204076576)

[2.2.2.1 BPMN Proses Pengelolaan Verifikasi Data Laporan Bencana 10](#_Toc204076577)

[2.2.2.2 BPMN Proses Publikasi Informasi Berita Bencana 11](#_Toc204076578)

[2.3 Identifikasi Aplikasi Sejenis 12](#_Toc204076579)

[2.4 Analisis Kebutuhan Sistem (atau Produk) 14](#_Toc204076580)

[2.5 Kinerja Sistem 15](#_Toc204076581)

BAB 3 [PEMODELAN DAN PERANCANGAN 17](#_Toc204076583)

[3.1 Arsitektur Sistem 17](#_Toc204076584)

[3.2 Pemodelan Sistem dan Data 17](#_Toc204076585)

[3.2.1 Use Case Diagram Aplikasi Astacala Rescue 17](#_Toc204076586)

[3.2.2 Activity Diagram Pusat Kendali Astacala Rescue 19](#_Toc204076587)

[3.2.2.1 Activity Diagram Login Pusat Kendali 19](#_Toc204076588)

[3.2.2.2 Activity Diagram Register Pusat Kendali 20](#_Toc204076589)

[3.2.2.3 Activity Diagram Register Pusat Kendali Verifikasi Pelaporan 21](#_Toc204076590)

[3.2.2.4 Activity Diagram Melihat Peta Interaktif Titik Kordinat Lokasi 23](#_Toc204076591)

[3.2.2.5 Activity Diagram Publikasi Informasi Berita Bencana 25](#_Toc204076592)

[3.2.2.6 Activity Diagram Update Data Pengguna 27](#_Toc204076593)

[3.2.2.7 Activity Diagram Delete Data Pengguna 29](#_Toc204076594)

[3.2.3 Entity Relationship Diagram Astacala Rescue 34](#_Toc204076595)

[3.2.4 Class Diagram Sistem Pusat Kendali Astacala Rescue 35](#_Toc204076596)

[3.3 Perancangan Antarmuka Sistem Pusat Kendali Astacala Rescue 36](#_Toc204076597)

[3.4 Kebutuhan Perangkat Keras dan Perangkat Lunak 50](#_Toc204076598)

[3.4.1 Pengembangan Sistem 50](#_Toc204076599)

[3.4.2 Implementasi Sistem 52](#_Toc204076600)

[3.5 Subbab Tambahan (apabila diperlukan) 53](#_Toc204076601)

[BAB 4 IMPLEMENTASI DAN PENGUJIAN 54](#_Toc204076602)

[4.1 Implementasi 54](#_Toc204076603)

[4.2 Pengujian 54](#_Toc204076604)

[BAB 5 PENUTUP 55](#_Toc204076605)

[5.1 Kesimpulan 55](#_Toc204076606)

[5.2 Saran 55](#_Toc204076607)

[DAFTAR PUSTAKA 56](#_Toc204076608)

[LAMPIRAN 57](#_Toc204076609)

# DAFTAR GAMBAR

[Gambar 2-1 Grafik Lama Penggunaan Internet 9](#_heading=h.wgnajtmm6gkf)

# DAFTAR TABEL

[Tabel 2-1 Lima Negara Pengguna Internet Tertinggi Dunia 10](#_heading=h.4lew9ss8amh)

# DAFTAR LAMPIRAN

[Lampiran 1 Gambar yang Terlalu Besar 17](#_heading=h.q39q0otfsxex)

[Lampiran 2 Scan Dokumen 18](#_heading=h.ayvtv8il2nub)

# BAB 1 PENDAHULUAN

## Latar Belakang

Indonesia merupakan negara yang memiliki kawasan geografis yang rawan terhadap berbagai jenis bencana alam seperti gempa bumi, banjir, tanah longsor, dan letusan gunung berapi. Tata letak geografis negara indonesia yang rawan akan bencana alam karena terletak di jalur tiga lempeng tektonik yang aktif, yaitu Indonesia-Australia di sebelah Selatan, Eurasia di sebelah Utara, dan lempeng Pasifik di Timur (Tjandra, 2017), Dalam kondisi darurat tersebut, kecepatan dan keakuratan informasi bencana alam menjadi aspek yang sangat krusial dalam proses penanganan dan pengambilan keputusan.

Indonesia memiliki banyak  organisasi yang aktif dalam kegiatan lingkungan dan tanggap bencana salah satunya adalah Yayasan Astacala yang turut berpartisipasi dalam memberikan bantuan langsung di lapangan. Salah satu pihak yang aktif berkontribusi dalam kegiatan penanggulangan bencana adalah Yayasan Astacala, sebuah organisasi non-profit (NGO) yang memiliki visi dan misi menekankan nilai pemberdayaan masyarakat dan dukungan dalam kegiatan sosial dan kemanusiaan, Yayasan sering kali mengerahkan relawan untuk membantu saat terjadi bencana, seperti yang terjadi pada saat gempa bumi yang melanda wilayah cianjur pada 21 november 2022 lalu.

Berdasarkan hasil wawancara dengan anggota yayasan Astacala, mengatakan bahwa Astacala berperan sebagai pusat kendali yang mengkoordinir relawan di lapangan kerap kali memiliki berbagai tantangan, terutama dalam pengelolaan data hasil assessment atau penilaian awal kondisi bencana yang dilakukan oleh para relawan di lapangan. Selama ini, proses pelaporan assessment bencana masih dilakukan secara manual melalui media komunikasi seperti WhatsApp, media sosial, dan pesan singkat. Metode ini menyebabkan beberapa kendala, di antaranya adalah rawannya terjadi miskomunikasi antara pusat kendali dengan relawan di lapangan/di lokasi bencana, ketidaklengkapan data yang diterima oleh pusat kendali, serta rendahnya validitas dan akurasi informasi yang diterima. Data yang tidak terstruktur dan tersebar melalui berbagai platform juga menyulitkan pusat kendali dalam proses verifikasi, dokumentasi, serta pengambilan keputusan yang cepat dan tepat.

Selain itu, pengelolaan data oleh pusat kendali Yayasan Astacala masih dilakukan secara konvensional, seperti pencatatan data historis bencana yang dilaporkan oleh relawan dengan manual seperti menggunakan Excel. Sistem ini tidak hanya menyulitkan dalam pengorganisasian data pelaporan yang semakin banyak, tetapi juga menghambat efisiensi kerja tim pusat kendali dalam mengakses, memverifikasi, dan memantau laporan bencana secara real-time, Dampak lainya yang terjadi ketika adanya keterbatasan sistem infrastruktur komunikasi yang menjembatani antara pusat kendali dan relawan saat melapor bencana dapat menyebabkan keterlambatan dalam penyampaian informasi bencana kepada masyarakat sekitar (Nugroho & Sulistyorini, 2019).

Berdasarkan permasalah tersebut, dibutuhkan suatu sistem digital yang mampu menjembatani kebutuhan antara relawan di lapangan dan pusat kendali dalam hal pelaporan dan pengelolaan data assessment bencana. Oleh karena itu, dikembangkanlah sebuah sistem berbasis web yang dirancang untuk mempermudah proses pelaporan data assessment oleh relawan dan mendukung pusat kendali dalam mengelola data tersebut secara terpusat dan sistematis. Aplikasi ini diharapkan proses pelaporan menjadi lebih akurat, terverifikasi, dan efisien, serta membantu Yayasan Astacala dalam mengambil langkah-langkah cepat dalam penanganan bencana.

## Rumusan Masalah

Sub bab Rumusan Masalah menegaskan kembali masalah-masalah yang akan diteliti sesuai dengan yang telah disebutkan pada sub bab Latar Belakang. Adapun rumusan masalah dari latar belakang tersebut adalah sebagai berikut:

1. Bagaimana merancang dan membangun suatu saluran komunikasi terpadu untuk membantu relawan Astacala di lapangan mengatasi kesulitan komunikasi dan koordinasi yang belum terorganisir, serta memitigasi risiko miskomunikasi dan ketidakakuratan data kebencanaan?
2. Bagaimana merancang dan membangun suatu platform aplikasi (*Astacala Rescue*) yang dapat mengakomodir kebutuhan operasional personel tanggap bencana dan relawan Astacala dalam situasi bencana, mencakup pelacakan, pelaporan dan koordinasi?
3. Bagaimana cara yang dilakukan tim pusat kendali dalam mengelola data assessment bencana yang dilaporkan oleh relawan secara terstruktur dan efisien?

## Tujuan

Tujuan adalah sebuah pernyataan sasaran yang hendak dicapai sebagai bentuk solusi terhadap masalah-masalah yang telah dirumuskan. Tujuan harus dapat terukur dan dibuktikan. Berikut adalah tujuan yang hendak dicapai sebagai jawaban atas Rumusan Masalah:

1. Merancang suatu saluran komunikasi terpadu yang membantu relawan dalam komunikasi dan koordinasi yang terorganisir, guna memitigasi miskomunikasi dan meningkatkan akurasi data informasi kebencanaan.
2. Membangun suatu platform aplikasi (*Astacala Rescue*) yang diperuntukkan bagi personel tanggap bencana dan relawan Astacala untuk mengakomodir kebutuhan operasional mereka pada saat situasi bencana.
3. Membangun dan merancang sistem berbasis web sebagai solusi tim pusat kendali Yayasan Astacala dalam mengelola data assessment bencana yang dilaporkan oleh relawan seperti fungsionalitas pengolahan dan pengarsipan data pelaporan bencana, sehingga pusat kendali Yayasan Astacala dapat mengakses, memverifikasi, dan memantau laporan bencana secara terstruktur dan efisien.

## Cakupan Pengerjaan

Cakupan pengerjaan berisi ruang lingkup pekerjaan (pengembangan produk) Tugas Akhir yang dikerjakan, penyediaan dataset dan constraint produk yang akan dibangun, serta hal-hal lain yang membedakan pekerjaan (jika ada dalam tim). Target pengerjaan yang direncanakan selama masa pengembangan tugas AKhir ini antara lain:

1. Perancangan dan pembuatan purwarupa (*prototype*) aplikasi pelaporan *Astacala Rescue* pada platform web.
2. Perancangan sistem informasi yang memuat data numerik, visual, maupun geografis bencana sebagai dasar operasional tanggap bencana bagi Yayasan Astacala
3. Audiensi dengan mitra terkait dalam rangka pengkoordinasian sistem informasi yang kolaboratif dan terintegrasi
4. Proyek ini dikerjakan secara berkelompok dengan pembagian tugas antar 2 anggota tim, seperti dibawah ini:
   1. Gibran: Berfokus pengembangan berbasis *web* dari sisi admin yang mencakup fungsionalitas yang dibutuhkan pada sistem pusat kendali Astacala Rescue
   2. Mikail: Berfokus pada pengembangan berbasis *mobile* dari sisi relawan yang mencakup fungsionalitas yang dibutuhkan pada sistem relawan Astacala Rescue

## Tahapan Pengerjaan

Tahapan pengerjaan proyek ini mengadopsi metodologi pengembangan perangkat lunak *System Development Life Cycle (SDLC) Waterfall* dengan 5 tahap. Pada masing-masing tahapan, dijelaskan hal-hal yang dilakukan dan tools yang digunakan.

![A diagram of a system  AI-generated content may be incorrect.](data:image/png;base64...)

1. Planning (Perencanaan)

Tahap awal merupakan tahapan untuk mengidentifikasi tujuan proyek, merumuskan masalah, dan mendefinisikan solusi. Identifikasi yang dilakukan pertama kali dengan melakukan wawancara kepada anggota yayasan Astacala untuk mencari tahu kebutuhan sistem yang dilakukan serta kendala yang dihadapi mitra. Hasil dari tahapan ini merupakan suatu dokumen kebutuhan awal dan gambaran umum sistem yang akan dikembangkan, sebagai awal perncanaan tahapan selanjutnya yaitu *system analyst.*

1. System Analysis (Analisis Sistem)

Tahapan ini merupakan tahapan yang dilakukan untuk menganalisis kebutuhan sistem lebih mendalam. Analisis dilakukan untuk menganalisis alur bisnis pengguna, skenario pengguna, *requirement specification* dan *user stories*. Hasil dari tahap ini berupa dokumen yang menggambarkan kebutuhan sistem yang akan menjadi acuan dalam perancangan di tahap berikutnya yaitu *system design.*

1. System Design (Desain Sistem)

Tahapan ini merupakan tahapan yang dilakukan untuk merancang arsitektur struktur komponen sistem dan desain antarmuka pengguna (UI). Perancangan yang dilakukan meliputi pemilihan teknologi, struktur database, diagram alur dan disain layout antarmuka (UI/UX). Hasil yang didapatkan dari tahapan ini adalah rancangan teknis dan disain antarmuka sistem yang siap untuk diimplementasikan di tahap selanjutnya yaitu tahapan *implementation.*

1. Implementation (Implementasi)

Tahapan ini merupakan tahapan yang dilakukan untuk mengimplementasikan kode dengan menyesuaikan arsitektur sistem dan desain antarmuka yang telah dibuat . Tim pengembang dibagi menjadi tiga bagian yaitu frontend, backend, integrasi API. Hasil dari tahapan ini merupakan sistem aplikasi yang berhasil dikembangkan sesuai dengan kebutuhan yang telah direncanakan dan akan diuji setiap fungsionalitas dan kestabilanya pada tahap selanjutnya yaitu *testing.*

1. Testing (Pengujian)

Tahapan ini merupakan tahapan terakhir yang mana bertujuan untuk memastikan prototype aplikasi Astacala Rescue telah dikembangkan sesuain dengan spesifikasi kebutuhan dan fungsi-fungsi dasar pada aplikasi dapat dijalankan dengan benar. Metode pengujian dilakukan secara internal dengan menggunakan beberapa motode, di antaranya *unit testing* untuk menguji setiap modul fungsionalitasnya secara terpisah, metode selanjutnya yaitu *integration testing* untuk memastikan setiap interaksi antar modul sesuain dengan perancangan. Setelah itu dilakukan juga pengujian berupa user acceptance testing (UAT) kepada aktor pengguna sistem, yakni anggota Astacala, guna mendapatkan masukan terhadap desain dan fungsionalitas awal. Hasil dari tahapan ini adalah sistem yang dirancang dan dibangun telah diverifikasi dan divalidasi.

## Timeline Pengerjaan Proyek

Jadwal pengerjaan dibutuhkan dari awal pengembangan sampai akhir pengembangan agar proyek pengembangan dapat terukur dan selesai tepat waktu, Berikut timeline jadwal pengerjaan:

**Tabel 1-1
Table Jadwal Pengerjaan**

|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **No** | **Deskripsi Kerja** | **Apr 25** | | | | **Mei 25** | | | | **Jun 25** | | | | **Jul 25** | | | |
| **1** | **2** | **3** | **4** | **1** | **2** | **3** | **4** | **1** | **2** | **3** | **4** | **1** | **2** | **3** | **4** |
| **1** | Perencanaan |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| **2** | Analisis Sistem |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| **3** | Desain Sistem |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| **4** | Implementasi |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| **5** | Pengujian |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |

# BAB 2 PERSYARATAN SISTEM

## 2.1 Deskripsi Instansi/Pengguna

Tugas Akhir ini bertujuan menyelesaikan permasalahan nyata yang dihadapi oleh Yayasan Astacala sebagai instansi pengguna. Berdasarkan wawancara yang telah dilakukan dengan perwakilan Yayasan Astacala, berikut adalah gambaran umum instansi/pengguna:

* + 1. **Latar Belakang Yayasan Astacala**

YAYASAN ASTACALA didirikan dengan maksud dan tujuan dibidang

1. Sosial:
   1. Membangun kesadaran masyarakat yang peduli akan pentingnya kelestarian lingkungan hidup.
   2. Meningkatkan kesejahteraan dan solidaritas sosial Masyarakat.
2. Kemanusiaan:
3. Sebagai sarana untuk berpartisipasi dalam Pembangunan sumber daya manusia (SDM).
4. Meningkatkan pengetahuan dan kecerdasan Masyarakat melalui usaha-usaha yang teratur, terencana, dan berkesinambungan.

YAYASAN ASTACALA mempunyai Visi dan Misi

1. Visi:
2. Menjaga dan melestarikan lingkungan hidup dan meningkatkan keterampilan serta kemampuan kegiatan sosial dan kemanusiaan.
3. Misi:
4. Meningkatkan kepedulian segenap unsur yang ada di dalam maupun di luar Yayasan akan arti penting kelestarian lingkungan hidup sebagai media kegiatan Yayasan.
5. Mensosialisasikan dan memberdayakan segenap unsur yang ada di dalam maupun di luar Yayasan untuk mendukung kegiatan sosial dan kemanusiaan

Yayasan Astacala menaungi UKM Astacala, UKM di kampus Telkom University yang merupakan perkumpulan Mahasiswa Pecinta Alam (MAPALA). Mereka kerap kali ikut turun sebagai relawan pada saat kejadian bencana alam, mereka berkoordinasi dengan relawan dan personel tanggap bencana, serta instansi negara Badan Penanggulangan Bencana (BNPB) setempat untuk koordinasi di Lokasi bencana.

Proyek platform Astacala Rescue merupakan inisiasi dari pengurus Astacala atas dasar pengalaman mereka saat terjun sebagai relawan di lokasi bencana. Tantangan utama yang dihadapi oleh relawan di Lokasi bencana ada di aspek komunikasi dan koordinasi mengenai keadaan yang terjadi di Lokasi bencana. Seperti, data mengenai titik-titik yang terdampak, jumlah korban dan kerusakan, dan kebutuhan atas data dan laporan yang terbaru pada saat terjadi bencana.

## Gambaran Sistem Saat Ini (atau Produk)

Sub bab ini merupakan suatu analisis sistem yang dilakukan saat ini pada mitra yang dituju serta usulan untuk pengembangan sistem informasi Astacala Rescue. Saat ini, proses pelaporan assessment Bencana relawan masih dilakukan secara manual melalui media komunikasi seperti WhatsApp, media sosial, dan pesan singkat dan pengarsipan dan pengelolaan data pelaporan Relawan oleh pusat kendali masih dilakukan secara konvensional, seperti pencatatan data historis bencana yang dilaporkan oleh relawan dengan manual seperti menggunakan Excel. Sistem ini memiliki keterbatasan, seperti rawannya terjadi miskomunikasi antara pusat kendali dengan relawan di lapangan/di lokasi Bencana saat melapor Bencana karena komunikasi tidak satu arah sehingga ketidaklengkapan data yang diterima oleh pusat kendali, hambatan efisiensi kerja tim pusat kendali dalam mengakses, memverifikasi, dan memantau laporan bencana secara real-time karena pencatatan dan pengolahan data Bencana secara konvensional. Terdapat proses bisnis yang menggambarkan sistem yang berjalan saat ini.

## 2.2.1 BPMN Alur Proses Sistem Saat Ini

![A diagram of a flowchart  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 2-1
BPMN AS IS Diagram Astacala Rescue**

Proses ini merupakan gambaran alur pelaporan data laporan bencana yang dilakukan oleh relawan di lapangan dan dikelola oleh pusat kendali. Proses dimulai ketika relawan menerima surat perintah tugas dari komunitas mereka untuk melakukan assessment data laporan bencana di Lokasi bencana. Sesampainya di Lokasi bencana relawan mengumpulkan informasi data bencana, kemudian mencatatnya pada formulir data laporan bencana sebagai kebutuhan data assessment. Relawan juga melengkapi data tersebut dengan dokumen yang telah disiapkan berupa data bencana dan surat perintah tugas turun bencana yang menjadi bukti legalitas pelaksanaan tugas. Sesudah semua data dan dokumen didapatkan, relawan mengirimkannya kepada pusat kendali Yayasan Astacala. Pengiriman data bencana melalui media komunikasi konvensional seperti WhatsApp atau media komunikasi lainnya, Dapat diketahui bahwa sistem pelaporan relawan dilakukan dengan manual dan tidak terintegrasi secara digital. Di lain sisi, pusat kendali akan menunggu sampai data pelaporan diterima. Setelah mendapatkan laporan dari relawan, pusat kendali melakukan pengelolaan, pengarsipan, dan verifikasi data pelaporan serta surat perintah tugas tersebut. Proses ini juga masih dilakukan dengan cara tradisional, contohnya dengan mencatat melalui *spreadsheet* seperti Excel. Setelah data ditelaah, pusat pengendali akan melaksanakan proses verifikasi. Apabila data dinilai tidak *valid* atau tidak lengkap dan tidak memenuhi standar, maka informasi itu tidak akan dipublikasikan di media sosial dan proses diakhiri di tahap tersebut. Akan tetapi, jika data dianggap *valid*, pusat kendali akan melanjutkan langkah dengan menyebarkan berita informasi bencana ke platform media sosial seperti Instagram. Publikasi ini ditujukan untuk memberikan informasi resmi kepada publik sebagai bagian dari tanggapan cepat terhadap keadaan darurat bencana.

## BPMN Fitur Utama Proses Pengelolaan Tanggap Bencana Astacala Rescue Usulan

*Business process model and notation* (BPMN) TO BE aplikasi pengelolaan tanggap Bencana Astacala Rescue memiliki Fitur utama yang meliputi verifikasi pelaporan tanggap bencana secara real-time dan publikasi informasi bencana. Laporan yang dikirim oleh relawan akan diterima langsung oleh pusat kendali untuk diverifikasi lebih dulu kelengkapan dan keakuratannya, sehingga dapat mempercepat proses pengambilan keputusan. Setelah data pelaporan dinyatakan valid oleh pusat kendali, informasi Bencana kemudian dipublikasikan melalui aplikasi mobile dalam bentuk berita informasi bencana, agar masyarakat menerima informasi yang akurat dan terkini.

## BPMN Proses Pengelolaan Verifikasi Data Laporan Bencana

![A diagram of a diagram  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 2-2
BPMN TO BE Proses Pengelolaan Verifikasi Data Laporan Bencana**

Proses Alur yang diusulkan pada tahap verifikasi pelaporan bencana relawan yang dilakukan oleh pusat kendali, proses kerja dimulai dari pusat kendali menerima notifikasi pelaporan data laporan bencana dari relawan dan pusat kendali mengakses halaman data pelaporan bencana. Setelah masuk ke halaman data pelaporan bencana, pusat kendali akan mengecek dan memverifikasi laporan yang sebelumnya telah dikirimkan oleh relawan yang tersimpan pada database sistem. Sistem akan secara otomatis menampilkan data pelaporan relawan kepada pusat kendali. Setelah itu, pihak pusat kendali akan menekan tombol verifikasi untuk menentukan status laporan tersebut.

Setelah tombol verifikasi ditekan, maka proses pengambilan keputusan untuk menentukan apakah data pelaporan relawan diterima atau tidak diterima, apabila laporan tidak diterima, maka sistem akan mengirimkan notifikasi bahwa pelaporan pelapor ditolak oleh pusat kendali, begitu Sebaliknya, apabila data pelaporan diterima, maka sistem akan mengirimkan notifikasi bahwa pelaporan pelapor diterima oleh pusat kendali. Pelapor kemudian menerima notifikasi bahwa pelaporannya diterima.

Proses alur sistem ini sangat membantu pusat kendali dalam memastikan setiap laporan yang dikirimkan oleh pelapor akan diverifikasi dan pelapor mendapatkan kejelasan status dari laporan mereka melalui notifikasi, baik diterima maupun ditolak, Proses ini meningkatkan transparansi serta mempercepat penyampaian informasi kepada pelapor.

## BPMN Proses Publikasi Informasi Berita Bencana

![](data:image/png;base64...)

**Gambar 2-3
BPMN TO BE Publikasi Berita Inormasi Bencana**

Pada sistem informasi manajemen bencana Astacala Rescue, pusat kendali memiliki kewenangan untuk mempublikasikan berita informasi bencana dari data laporan yang telah diverifikasi dan diterima dari relawan. Alur proses dimulai ketika pusat kendali mengakses halaman publikasi berita informasi bencana. Pada halaman ini, sistem akan menampilkan daftar berita yang telah dipublikasikan sebelumnya yang telah tersimpan di dalam database. Untuk membuat berita baru, pusat kendali dapat menekan tombol buat berita bencana. Selanjutnya, sistem akan menampilkan formulir kebutuhan berita bencana yang harus diisi oleh pusat kendali dengan informasi yang relevan dan valid berdasarkan data pelaporan yang didapat. Setelah formulir diisi, sistem akan melakukan pengecekan kelengkapan data. Jika formulir tidak diisi secara lengkap, maka sistem tidak akan mengizinkan proses publikasi, dan proses dihentikan, apabila jika formulir diisi secara lengkap, maka informasi berita bencana akan dikirimkan untuk dipublikasikan. Kemudian sistem memproses dan menampilkan berita informasi bencana pada halaman utama (*homepage*) aplikasi mobile pengguna Astacala Rescue, sehingga informasi bencana yang telah diverifikasi bisa dilihat oleh masyarakat atau pengguna aplikasi.

## Identifikasi Aplikasi Sejenis

Sebagai acuan dan pembanding aplikasi Astacala Rescue yang akan dikembangkan dengan beberapa sistem atau aplikasi yang relevan dengan fungsionalitas pelaporan bencana atau manajemen data pelaporan oleh pusat kendali dan fungsionalitas lainya yang serupa:

**Tabel 2-1
Perbandingan Aplikasi Sejenis**

| **Fitur/Aspek Sistem** | **Astacala Rescue** | **SIAGA BPBD** | **PetaBencana.id** | **Logistik BNPB** |
| --- | --- | --- | --- | --- |
| **Pelaporan Data Asessment Bencana Relawan** | Relawan dapat melaporkan terkait assessment data bencana secara langsung melalui aplikasi mobile apps Astacala Rescue | Aplikasi tidak menyediakan pelaporan langsung oleh relawan, data laporan didapatkan dan dikelola langsung oleh petugas BPBD | Sistem bersifat *crowdsourcing,* laporan masuk secara otomatis ke sistem melalui informasi bencana yang didapatkan di media sosial (Twitter, Telegram, Whatssapp) sehingga tidak ada proses validasi oleh pusat kendali secara struktural | Aplikasi tidak menyediakan pelaporan oleh relawan |
| **Validasi & Pengolahan Data oleh Pusat Kendali** | Data pelaporan relawan tersimpan di sistem *dashboard* pusat kendali berbasis web secara *real-time.* Pusat kendali melakukan validasi dan pengolahan data sebelum dipublikasikan ke aplikasi Astacala Rescue | Data pelaporan assessment data bencana langsung dikelola oleh petugas BPBD (pemerintah) | Tidak memiliki alur sistem validasi oleh pusat kendali, sistem secara otomatis mendapatkan informasi bencana melalui sosial media karena sistem bersifat *crowdsourcing* | Memiliki sistem pengolahan dan validasi informasi data bencana yang ketat oleh pusat kendali |
| **Manajemen User/Relawan dan Admin** | Aktor pengguna terdiri dari relawan dan admin atau pusat kendali. Relawan memiliki akses terbatas untuk data pelaporan, sementara admin atau pusat kendali mengelola semua data laporan yang masuk, validasi dan penyebaran informasi | Sistem tidak mendukung manajemen relawan, karena sistem hanya digunakan oleh petugas resmi pemerintah BPBD | Sistem tidak mendukung manajemen pengguna atau relawan, karena siapapun dapat melaporkan bencana tanpa perlu membuat akun | Sistem tidak mendukung manajemen pengguna atau relawan, karena sistem ini berbasis internal hanya pihak pihak terkait logistik resmi yang dapat mengakses sistem tersebut |
| **Pengiriman Informasi balik terkait data asessment bencana yang diperoleh pusat kendali kepada relawan/pengguna lainya melalui *mobile apps*** | Sistem web pusat kendali mendukung pengiriman informasi bencana ke aplikasi *mobile apps,* informasi data bencana yang telah divalidasi oleh pusat kendali atas laporan relawan akan dikirim balik ke aplikasi *mobile apps* Astacala Rescue sebagai informasi berita bencana | Sistem pusat kendali  tidak memiliki pengiriman informasi balik secara langsung ke publik, karena komunikasi bersifat satu arah antara BPBD pusat ke pihak internal mereka | Informasi bencana diperlihatkan secara terbuka pada peta interaktif berbasis web. Tidak ada pengiriman informasi bencana personal atau melalui aplikasi *mobile* | Sistem tidak mendukung pengiriman informasi balik ke relawan atau pengguna publik, karena sistem hanya digunakan oleh pengelola logistik internal untuk pendistribusian bantuan |

## Analisis Kebutuhan Sistem (atau Produk)

Berdasarkan analisis terhadap pengguna, sistem saat ini, dan aplikasi sejenis, kebutuhan fungsional dan non-fungsional untuk sistem Astacala Rescue adalah sebagai berikut:

A. **Kebutuhan Fungsional**

1. **Manajemen Pengguna & Autentikasi:** Sistem harus menyediakan fungsi login yang aman, membedakan peran (Relawan, Pusat Kendali), dan memungkinkan Pusat Kendali mengelola akun Relawan.
2. **Pelaporan Bencana:** Relawan harus bisa membuat laporan via mobile, mencakup deskripsi, data korban/dampak, kebutuhan, melampirkan foto/video, dan otomatis melampirkan koordinat GPS.
3. **Verifikasi Laporan:** Pusat Kendali harus bisa meninjau, memvalidasi (Valid/Tidak Valid/Revisi), dan memberi catatan pada laporan yang masuk.
4. **Publikasi Berita Bencana:** Pusat kendali melakukan publikasi berita bencana ke aplikasi *mobile* Astacala Rescue dari data pelaporan yang diperoleh dari relawan atau pelapor data bencana yang sudah di verifikasi akan valid data pelaporan relawan dan
5. **Pemetaan Lokasi:** Menampilkan laporan valid sebagai *marker* di peta interaktif (via Google Maps API atau sejenis) yang dapat diakses oleh Relawan dan Pusat Kendali.
6. **Forum Diskusi:** Menyediakan ruang diskusi internal berbasis topik atau kejadian bencana antar pengguna.
7. **Notifikasi:** Memberikan notifikasi *real-time* untuk kejadian penting (laporan baru masuk, laporan terverifikasi, pengumuman).

B. **Kebutuhan Non-Fungsional**

1. **Kinerja:** Responsivitas tinggi, waktu proses cepat.
2. **Keandalan:** Ketersediaan tinggi, minim *downtime*, data tidak hilang.
3. **Keamanan:** Autentikasi aman, enkripsi data (HTTPS), proteksi terhadap akses tidak sah.
4. **Ketergunaan:** Antarmuka intuitif, mudah dipelajari dan digunakan oleh pengguna dengan latar belakang teknis beragam.
5. **Skalabilitas:** Kemampuan menangani peningkatan jumlah pengguna dan data di masa depan.
6. **Portabilitas:** Aplikasi mobile berjalan di Android, aplikasi web diakses via browser modern.
7. **Maintainabilitas:** Kode terstruktur, mudah dipahami dan dimodifikasi untuk pengembangan selanjutnya.

## Kinerja Sistem

Kinerja sistem pusat kendali Astacala Rescue dapat diukur dari kecepatan, kapasitas, efisiensi, dan tingkat keberhasilan pengguna dalam mengoperasikan sistem. Sistem pusat kendali Astacala Rescue ini dirancang untuk memproses dan menampilkan data pelaporan bencana secara real-time dalam waktu kurang dari 5 detik sejak laporan diverifikasi masuk, serta memungkinkan proses validasi pelaporan dan publikasi informasi data bencana selesai dalam waktu maksimal 15 detik. Dari sisi kapasitas, sistem ditargetkan dapat menangani lebih dari 200 laporan per hari tanpa penurunan performa sistem dengan penggunaan sumber daya server seperti CPU dan memori tetap stabil di bawah 70% pada kondisi sumber daya yang tinggi. Sistem pusat kendali Astacala Rescue mudah digunakan oleh admin pusat kendali, tingkat keberhasilan User Acceptance Testing (UAT) ditargetkan mencapai lebih dari 90%, yang menunjukkan bahwa antarmuka sistem telah mendukung efisiensi kerja, kemudahan navigasi, dan kejelasan informasi dalam proses pengelolaan laporan Bencana oleh pusat kendali.

# BAB 3

# PEMODELAN DAN PERANCANGAN

## Arsitektur Sistem

Arsitektur sistem Astacala Rescue dibuat untuk mendukung integrasi dan kolaborasi antara bermacam-macam komponen, perangkat, dan platform. Sistem ini menerapkan pendekatan client-server yang berbasis web dan mobile, di mana para relawan memanfaatkan aplikasi mobile berbasis Flutter untuk melaporkan data penilaian bencana, sedangkan pusat kontrol mengakses sistem lewat aplikasi web berbasis Laravel.

Interaksi antara aplikasi mobile dan web dilakukan melalui RESTful API yang memfasilitasi pertukaran data secara terstruktur dan real-time. Sistem backend terhubung dengan database MySQL pusat yang berfungsi sebagai sumber utama untuk penyimpanan dan pengelolaan data. Semua elemen aplikasi mulai dari antarmuka pengguna, layanan API, hingga sistem autentikasi—dibuat untuk berfungsi secara konsisten di berbagai sistem operasi dan perangkat, dengan memanfaatkan teknologi lintas platform dan layanan web.

Arsitektur ini juga memungkinkan integrasi data dari luar seperti koordinat lokasi melalui Google Maps API dan mendukung akses multi-peran (relawan dan admin), sehingga seluruh proses pelaporan, validasi, dan distribusi informasi bencana dapat berlangsung dengan efisien, fleksibel, dan terpusat

## Pemodelan Sistem dan Data

## Use Case Diagram Aplikasi Astacala Rescue

Sebagai acuan tim pengembang dengan mengembangkan fungsionalitas apa saja yang akan diterapkan pada aplikasi Astacala Rescue dari setiap *actor* yang menggunakan aplikasi ini, maka tim pengembang membuat identifikasi fungsionalitas utama apa saja yang digunakan dalam pengembangan ini dengan menggunakan *use case diagram* seperti gambar berikut.

![A diagram of a company  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-1
Use Case Diagram Astacala Rescue**

![A diagram of a diagram  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-2**

**Use Case Diagram Sistem Web Pusat Kendali Astacala Rescue**

## Activity Diagram Pusat Kendali Astacala Rescue

Activity diagram merupakan alur aktivitas yang terjadi pada sistem pusat kendali Astacala Rescue. Sistem ini digunakan untuk mengelola data pelaporan bencana dari pelaporan relawan, melakukan verifikasi pelaporan, penyebaran atau publikasi informasi berita bencana ke aplikasi mobile pengguna dan pengelolaan data data laiya yang diperoleh pusat kendali. Activity diagram pusat kendali Astacala Rescue menjelaskan alur proses kegiatan yang dilakukan pusat kendali dari awal proses sampai akhir proses.

## 3.2.2.1 Activity Diagram Login Pusat Kendali

Pada proses alur yang diusulkan, pusat kendali diarahkan untuk melakukan login akun admin atau pusat kendali sebelum mengakses website admin atau pusat kendali dengan akun yang telah terdaftar.

![A diagram of a system  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-3
Activity diagram Login Pusat Kendali**

## 3.2.2.2 Activity Diagram Register Pusat Kendali

Pada proses alur yang diusulkan, pusat kendali diperintahkan untuk membuat akun dengan membuat username dan password pusat kendali setelah itu pusat kendali juga diarahkan untuk mengisi data diri pusat kendali.

![A diagram of a diagram  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-4
Activity diagram Register Pusat Kendali**

## 3.2.2.3 Activity Diagram Register Pusat Kendali Verifikasi Pelaporan

Proses Alur yang diusulkan pada tahap verifikasi pelaporan bencana relawan yang dilakukan oleh pusat kendali, proses kerja dimulai dari pusat kendali menerima notifikasi pelaporan data laporan bencana dari relawan dan pusat kendali mengakses halaman data pelaporan bencana. Setelah masuk ke halaman data pelaporan bencana, pusat kendali akan mengecek dan memverifikasi laporan yang sebelumnya telah dikirimkan oleh relawan yang tersimpan pada database sistem. Sistem akan secara otomatis menampilkan data pelaporan relawan kepada pusat kendali. Setelah itu, pihak pusat kendali akan menekan tombol verifikasi untuk menentukan status laporan tersebut.

Setelah tombol verifikasi ditekan, maka proses pengambilan keputusan untuk menentukan apakah data pelaporan relawan diterima atau tidak diterima, apabila laporan tidak diterima, maka sistem akan mengirimkan notifikasi bahwa pelaporan pelapor ditolak oleh pusat kendali, begitu Sebaliknya, apabila data pelaporan diterima, maka sistem akan mengirimkan notifikasi bahwa pelaporan pelapor diterima oleh pusat kendali. Pelapor kemudian menerima notifikasi bahwa pelaporannya diterima.

Proses alur sistem ini sangat membantu pusat kendali dalam memastikan setiap laporan yang dikirimkan oleh pelapor akan diverifikasi dan pelapor mendapatkan kejelasan status dari laporan mereka melalui notifikasi, baik diterima maupun ditolak, Proses ini meningkatkan transparansi serta mempercepat penyampaian informasi kepada pelapor.

![A diagram of a data flow  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-5
Activity diagram verifikasi atau pengecekan pelaporan data Bencana**

## 3.2.2.4 Activity Diagram Melihat Peta Interaktif Titik Kordinat Lokasi

**Bencana**

Dalam sistem pelaporan bencana, pusat kendali dapat melihat peta interaktif berdasarkan titik koordinat lokasi bencana yang dikirimkan oleh relawan ketika melapor bencana. Alur proses ini bermulai ketika pusat kendali masuk ke halaman data pelaporan bencana. Setelah masuk halaman data pelaporan bencana, sistem akan menampilkan data pelaporan relawan yang telah tersimpan di database sistem. Dari tampilan ini, pusat kendali dapat memilih salah satu titik koordinat pelaporan yang ingin divisualisasikan dalam bentuk peta interaktif.

Setelah titik koordinat dipilih, pusat kendali akan mengklik tombol berbentuk mata untuk melihat detail titik koordinat. Selanjutnya, sistem akan melakukan pengecekan ketersediaan data koordinat yang dipilih, dibantu oleh layanan pihak ketiga, yaitu API Maps, untuk memastikan koordinat tersebut dapat divisualisasikan dalam peta. Pada tahap keputusan, jika titik koordinat tersedia, maka sistem akan menampilkan peta interaktif berdasarkan koordinat tersebut, sehingga pusat kendali dapat melihat secara visual lokasi kejadian bencana. Namun, jika titik koordinat tidak tersedia atau tidak valid, maka sistem tidak akan menampilkan peta interaktif, dan proses berhenti.

Proses ini memastikan bahwa data pelaporan relawan yang mengandung informasi lokasi dapat dimanfaatkan dengan optimal dalam bentuk visualisasi geografis, sehingga mempermudah pusat kendali dalam mengambil tindakan atau keputusan berdasarkan lokasi kejadian yang akurat.

![A diagram of a data flow  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-6
Activity diagram Melihat Peta Interaktif Titik Kordinat Lokasi Bencana**

## 3.2.2.5 Activity Diagram Publikasi Informasi Berita Bencana

Pada sistem informasi manajemen bencana Astacala Rescue, pusat kendali memiliki kewenangan untuk mempublikasikan berita informasi bencana dari data laporan yang telah diverifikasi dan diterima dari relawan. Alur proses dimulai ketika pusat kendali mengakses halaman publikasi berita informasi bencana. Pada halaman ini, sistem akan menampilkan daftar berita yang telah dipublikasikan sebelumnya yang telah tersimpan di dalam database. Untuk membuat berita baru, pusat kendali dapat menekan tombol buat berita bencana. Selanjutnya, sistem akan menampilkan formulir kebutuhan berita bencana yang harus diisi oleh pusat kendali dengan informasi yang relevan dan valid berdasarkan data pelaporan yang didapat. Setelah formulir diisi, sistem akan melakukan pengecekan kelengkapan data. Jika formulir tidak diisi secara lengkap, maka sistem tidak akan mengizinkan proses publikasi, dan proses dihentikan, apabila jika formulir diisi secara lengkap, maka informasi berita bencana akan dikirimkan untuk dipublikasikan. Kemudian sistem memproses dan menampilkan berita informasi bencana pada halaman utama (*homepage*) aplikasi mobile pengguna Astacala Rescue, sehingga informasi bencana yang telah diverifikasi bisa dilihat oleh masyarakat atau pengguna aplikasi.

![A diagram of a diagram  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-7
Activity diagram Publikasi informasi berita Bencana**

## 3.2.2.6 Activity Diagram Update Data Pengguna

Pada sistem informasi manajemen bencana Astacala Rescue, pusat kendali memiliki wewenang untuk mengubah data user, baik data pengguna maupun data admin. Proses dimulai ketika pusat kendali mengakses halaman data pengguna atau mengakses halaman data admin yang berisi daftar lengkap informasi pengguna pada halaman data pengguna dan admin pada halaman data admin yang tersimpan pada database sistem. Setelah masuk kedalam halaman, sistem secara otomatis menampilkan data-data user dari database untuk ditinjau dan dikelola.

Ketika pusat kendali ingin memperbarui data tertentu, pusat kendali dapat menekan tombol update pada baris data yang dituju. Setelah itu, sistem akan menampilkan formulir pengubahan data pada data yang dipilih, kemudian pusat kendali melakukan perubahan pada informasi yang diperlukan dalam formulir tersebut. Setelah selesai melakukan pengubahan data, pusat kendali menekan tombol simpan pada halaman tersebut, dan sistem akan memperbarui data di dalam database. Proses ini diakhiri dengan konfirmasi bahwa data telah berhasil diubah dan tersimpan untuk memastikan akurasi dan kelengkapan informasi user dalam sistem.

![A diagram of a system  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-8
Activity diagram update data pengguna**

## 3.2.2.7 Activity Diagram Delete Data Pengguna

Pada sistem informasi manajemen bencana Astacala Rescue, pusat kendali memiliki wewenang untuk menghapus data pengguna dan manajemen yang disimpan dalam sistem. Proses dimulai ketika pusat kontrol mengakses situs web data pengguna. Ini termasuk daftar lengkap informasi pengguna dan administrator. Setelah halaman terbuka, sistem menampilkan semua data pengguna dari database.

Apabila pusat kendali ingin menghapus salah satu data, pusat kendali dapat menekan tombol delete pada baris data yang dituju. Selanjutnya, sistem akan menampilkan tombol konfirmasi untuk memastikan bahwa data benar-benar ingin dihapus, lalu pusat kendali menekan tombol *delete*, dan sistem akan melakukan verifikasi penghapusan data, apabila pusat kendali membatalkan proses ini, maka data tidak akan dihapus dan proses berakhir. Namun jika verifikasi disetujui pusat kendali maka data tersebut akan dihapus secara permanen dari sistem, dan sistem memperbarui database serta menampilkan konfirmasi bahwa data berhasil dihapus. Proses ini memastikan bahwa pengelolaan data user tetap terkontrol dengan baik oleh pusat kendali.

![A diagram of a data flow  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-9
Activity diagram delete data pengguna**

![A diagram of a system  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-10
Activity diagram update data admin**

![A diagram of a data flow  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-11
Activity diagram delete data admin**

![A diagram of a system  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-11
Activity diagram Forum Diskusi Berita Bencana**

## 3.2.3 Entity Relationship Diagram Astacala Rescue

Entity Relationship Diagram (ERD) pada aplikasi Astacala Rescue merupakan representasi visual dari struktur basis data yang digunakan pada sistem berbasis web pusat kendali Aplikasi Astacala Rescue dan sistem berbasis *mobile* pengguna aplikasi Astacala Rescue.

![A diagram of a diagram  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-12
ERD Aplikasi Astacala Rescue**

## 3.2.4 Class Diagram Sistem Pusat Kendali Astacala Rescue

Class Diagram yang digunakan aplikasi Astacala Rescue merupakan model sistem berbasis *object oriented programming* (OOP) yang mendefinisikan struktur kelas, atribut, metode dan relasi antar kelas pada sistem pusat kendali. Diagram ini menggambarkan komponen-komponen kelas utama seperti user admin/pusat kendali dan pengguna/relawan. Setiap kelas memiliki atribut dan fungsi jelas yang mencerminkan peranya pada sistem, seperti pengelolaan laporan assessment data bencana relawan, publikasi berita bencana dan akses forum sistem mobile pengguna. Class Diagram ini dapat membantu tim pengembang memahami alur logika program dan membangun sistem yang terstruktur, serta mudah untuk dikembangkan.

![A screenshot of a computer program  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-13
Class Diagram Aplikasi Astacala Rescue**

## 3.3 Perancangan Antarmuka Sistem Pusat Kendali Astacala Rescue

Perancangan antarmuka sistem pusat kendali Astacala Rescue berbasis web yang digunakan pusat kendali sebagai berikut:

* 1. Halaman dashboard pusat kendali

Halaman ini merupakan halaman utama pada sistem pusat kendali, pada halaman ini juga terdapat sidebar dan *icon icon* yang dapat mengarahkan atau *direct* ke halaman lainya:

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-14
Disain Antarmuka Halaman Dashboard**

1. Halaman data pelaporan relawan

Pada halaman ini admin atau pusat kendali dapat melihat data data informasi assessment bencana yang telah dilaporkan oleh relawan atau pengguna aplikasi, pada halaman ini admin atau pusat kendali dapat melakukan update data informasi assessment bencana yang telah dilapor oleh relawan atau pengguna aplikasi, pusat kendali dapat menghapus laporan dan pusat kendali juga dapat melakukan verifikasi atau pengecekan data yang telah diterima dari pelapor. Pertimbangan terkait data pelaporan diterima atau tidak diterima oleh pusat kendali, informasi tersebut akan diberikan kepada pelapor atau relawan melalui fitur notifikasi aplikasi mobile pelapor atau relawan:

![A white rectangular object with black text  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-15
Disain Antarmuka Halaman Data Pelaporan**

![A screenshot of a calendar  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-16
Disain Antarmuka Halaman Penghapusan Data Pelaporan**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-17
Disain Antarmuka Halaman Edit Data Pelaporan**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-18
Disain Antarmuka Halaman Alert Menghapus Data Pelaporan**

1. Peta Interaktif Detail Titik Kordinat

Pada halaman data pelaporan asessment bencana yang diberikan relawan, admin dapat melihat peta interaktif detail titik kordinat lokasi bencana yang sesuai dengan titik kordinat lokasi bencana yang diberikan oleh pengguna saat melaporkan data asessment bencana:

![A screenshot of a map  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-19
Disain Antarmuka Halaman Detail Lokasi Bencana**

1. Halaman data pengguna

Pada halaman ini admin atau pusat kendali dapat melihat seluruh data identitas pengguna aplikasi dan admin atau pusat kendali juga dapat mengupdate dan menghapus data pengguna:

![A white rectangular grid with black text  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-20
Disain Antarmuka Halaman Data Pengguna**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-21
Disain Antarmuka Halaman Menghapus Data Pengguna**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-22
Disain Antarmuka Halaman Mengedit Data Pengguna**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-23
Disain Antarmuka Menampilkan Konfirmasi Edit Pengguna**

1. Halaman data admin

Pada halaman ini admin atau pusat kendali dapat melihat seluruh data data admin atau pusat kendali yang dapat mengelola pengguna aplikasi ASTACALA Rescue dan admin atau pusat kendali juga dapat mengupdate dan menghapus data admin atau pusat kendali:

![A white grid with black text  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-24
Disain Antarmuka Menampilkan Halaman Data Admin**

![A screenshot of a calendar  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-25
Disain Antarmuka Menampilkan Konfirmasi Menghapus Data Admin**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-26
Disain Antarmuka Menampilkan Halaman Edit Data Admin**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-27
Disain Antarmuka Menampilkan Alert Konfirmasi Edit Data Admin**

1. Halaman publikasi berita informasi bencana

Pada halaman ini admin dapat melakukan publikasi informasi berita bencana dengan kepada pengguna aplikasi Astacala Rescue melalui aplikasi *mobile* Astacala Rescue. Data berita informasi bencana yang akan dipublikasi oleh pusat kendali menggunakan data pelaporan bencana yang telah di verifikasi oleh pusat kendali :

![A white rectangular object with black text  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-28
Disain Antarmuka Menampilkan Halaman Publikasi Berita Informasi Bencana**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-29
Disain Antarmuka Menampilkan Halaman Formulir Buat Berita Bencana**

![A white rectangular object with black text  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-30
Disain Antarmuka Menampilkan Data Berita Informasi Bencana Masuk Kedalam Table Publikasi Berita Informasi Bencana**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-31
Disain Antarmuka Menampilkan Verifikasi apakah Data Publikasi Berita Informasi Bencana Masuk ingin di *publish* atau tidak**

1. Halaman notifikasi pusat kendali

Halaman ini merupakan halaman yang berisi notifikasi pelaporan bencana yang dilaporkan oleh relawan, pada halaman notifikasi juga terdapat tombol detail yang mengarahkan admin ke halaman data pelaporan tersebut :

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-32
Disain Antarmuka Menampilkan Halaman Notifikasi Pelaporan Bencana**

1. Halaman profile pusat kendali

Halaman ini merupakan halaman yang digunakan pusat kendali untuk melihat profil akun yang digunakan  dan pusat kendali dapat mengupdate akun profil yang pusat kendali gunakan :

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-33
Disain Antarmuka Menampilkan Halaman Profil Pusat Kendali**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-34
Disain Antarmuka Menampilkan Halaman Edit Profil Pusat Kendali Atau Admin**

1. Halaman Kelola Forum Diskusi Aplikasi Mobile Pengguna

Pada halaman ini pusat kendali dapat melihat isi forum diskusi pengguna aplikasi mobile pada berita Bencana yang telah dipublikasi oleh pusat kendali serta memiliki akses dalam berkomentar dan membalas komentar pengguna.

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-35
Disain Antarmuka daftar daftar berita Bencana yang telah di publikasi oleh pusat kendali**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-36
Disain Antarmuka isi forum diskusi berita Bencana**

![A screenshot of a computer  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-37
Disain Antarmuka balasan komentar pusat kendali**

1. Halaman login admin atau pusat kendali

Pada halaman ini admin atau pusat kendali diarahkan untuk melakukan login akun admin atau pusat kendali sebelum mengakses website admin atau pusat kendali dengan akun yang telah terdaftar:

![A close up of a red vest  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-38
Disain Antarmuka Menampilkan Halaman *Login* Pusat Kendali Atau Admin**

1. Halaman daftar akun admin atau pusat kendali

Pada halaman ini admin atau pusat kendali diperintahkan untuk membuat akun dengan membuat username dan password admin atau pusat kendali setelah itu admin atau pusat kendali juga diarahkan untuk mengisi data diri admin :

![A close up of a red vest  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-39
Disain Antarmuka Menampilkan Halaman *Register* Pusat Kendali Atau Admin**

![A close up of a red vest  AI-generated content may be incorrect.](data:image/png;base64...)

**Gambar 3-40
Disain Antarmuka Menampilkan Halaman Isi Data Diri *Register* Pusat Kendali Atau Admin**

## 3.4 Kebutuhan Perangkat Keras dan Perangkat Lunak

### 3.4.1 Pengembangan Sistem

Membahas kebutuhan perangkat keras dan perangkat lunak yang digunakan Pengembangan Aplikasi Astacala Rescue.

**Tabel 2-1
Spesifikasi Kebutuhan Perangkat Keras**

|  |  |  |  |
| --- | --- | --- | --- |
| **NO** | **Perangkat** | **Spesifikasi** | **Kegunaan** |
| 1 | SSD | 477 GB | Penyimpanan data, asset dan *source code* |
| 2 | Laptop | **-** | Perangkat yang digunakan untuk pengembangan sistem |
| 3 | CPU | Intel i3 | Memproses pengembangan dan aplikasi |
| 4 | RAM | 12 GB | Mendukung kinerja sistem sebagai media penyimpanan sementara |
| 5 | Smartphone | Spesifikasi middle range | Pengujian aplikasi pada perangkat keras |

|  |  |  |  |
| --- | --- | --- | --- |
| **No** | **Perangkat** | **Versi** | **Kegunaan** |
| 1 | Visual Studio Code | v 1.101.1 | kode editor sebagai sarana pengembangan aplikasi |
| 2 | Android Studio | 2023.2.1 | Pengembangan aplikasi mobile |
| 3 | Dart (Flutter) | v 3.110.0 | Implementasi aplikasi mobile multi platform |
| 4 | Apache | v 2.4.54 | Web server yang bertugas untuk menyajikan aplikasi berbasis web kepada pengguna |
| 5 | Figma | v 125.4.8 | perangkat lunak yang digunakan untuk membuat disain antarmuka (UI/UX) |
| 6 | Postman | v 11.45.6 | Perangkat lunak yang digunakan untuk uji coba dan pengelola API |
| 7 | Mysql | 8.0.30 | Database untuk menyimpan data yang berada di sistem pengembangan |
| 8 | XAMPP | v3.3.0 | Server lokal yang menyediakan (Apache, Mysql, PHP) untuk menjalankan aplikasi berbasis web secara *online* |
| 9 | Laravel | 12.0 | Framework PHP yang digunakan untuk membangun aplikasi berbasis web yang terstruktur dengan metode OOP |
| 10 | Browser | V100+ | Browser digunakan untuk menampilkan antarmuka pada sistem yang dibangun |

### Implementasi Sistem

Membahas rekomendasi kebutuhan perangkat keras dan perangkat lunak dengan minimal yang digunakan dalam pengembangan Aplikasi Astacala Rescue.

**Tabel 2-2
Spesifikasi Kebutuhan Perangkat Keras**

|  |  |  |  |
| --- | --- | --- | --- |
| **NO** | **Perangkat** | **Spesifikasi** | **Kegunaan** |
| 1 | SSD | 256 GB | Penyimpanan data, asset dan *source code* |
| 2 | Laptop | **-** | Perangkat yang digunakan untuk pengembangan sistem |
| 3 | CPU | Gen 8 | Memproses pengembangan dan aplikasi |
| 4 | RAM | 8 GB | Mendukung kinerja sistem sebagai media penyimpanan sementara |
| 5 | Smartphone | Spesifikasi RAM 3GB, penyimpanan 32GB dan terdapat fitur GPS aktif | Pengujian aplikasi pada perangkat keras |

|  |  |  |  |
| --- | --- | --- | --- |
| **No** | **Perangkat** | **Versi** | **Kegunaan** |
| 1 | Visual Studio Code | v 1.70 | kode editor sebagai sarana pengembangan aplikasi |
| 2 | Android Studio | 2021.3.1 (Dolphin) | Pengembangan aplikasi mobile |
| 3 | Dart (Flutter) | v 3.0.0 | Implementasi aplikasi mobile multi platform |
| 4 | Apache | v 2.4.54 | Web server yang bertugas untuk menyajikan aplikasi berbasis web kepada pengguna |
| 5 | Figma | terbaru | perangkat lunak yang digunakan untuk membuat disain antarmuka (UI/UX) |
| 6 | Postman | v 10 | Perangkat lunak yang digunakan untuk uji coba dan pengelola API |
| 7 | Mysql | 8.0 | Database untuk menyimpan data yang berada di sistem pengembangan |
| 8 | XAMPP | V8.0.0 | Server lokal yang menyediakan (Apache, Mysql, PHP) untuk menjalankan aplikasi berbasis web secara *online* |
| 9 | Laravel | 9.X | Framework PHP yang digunakan untuk membangun aplikasi berbasis web yang terstruktur dengan metode OOP |
| 10 | Browser | V100+ | Browser digunakan untuk menampilkan antarmuka pada sistem yang dibangun |

## Subbab Tambahan (apabila diperlukan)

Apabila dibutuhkan, Anda dapat menambahkan subbab baru.

# BAB 4 IMPLEMENTASI DAN PENGUJIAN

## Implementasi

Membahas implementasi dari sistem atau produk, antara lain gambar struktur program atau modul menggunakan structured chart, kebutuhan performansi seperti interaksi perangkat lunak dengan manusia, jumlah terminal (komputer) yang dibutuhkan, jumlah pengguna dan deskripsi pengguna, atau hal lain yang diperlukan seperti langkah-langkah instalasi dan konfigurasi aplikasi yang telah dikembangkan ke dalam sistem yang sebenarnya dan langkah-langkah persiapan penerapan aplikasi ke dalam organisasi. Dapat pula menjelaskan antarmuka yang terdapat pada program atau produk yang telah dibangun.

## Pengujian

Membahas pengujian dari sistem yang telah dibuat. Pengujian dapat dilakukan secara *blackbox testing*, *whitebox testing* atau yang lainnya. Pengujian dapat juga melibatkan pengguna lain (selain penulis sendiri), setidaknya lakukan 4 kali pengujian berikan gambaran umum tentang sistem yang anda buat, pandu pengguna agar mengetahui sistem secara umum seperti apa, dan biarkan pengguna mengeksplorasi masing-masing halaman yang ada, dan catat apa saja yang dilakukan oleh pengguna dan hasil yang didapatkan. Dokumentasi dari pengujian dapat dilampirkan, apabila diperlukan.

Umumnya pengujian dibuat dalam bentuk tabel, terdapat nama pengujian, tujuan pengujian, hasil pengujian dan kesimpulan.

Subbab lain yang dianggap dapat ditambahkan untuk lebih meyakinkan bahwa sistem atau produk yang dibuat layak diimplementasikan adalah audit sistem informasi. Penjelasan pada subbab ini adalah hasil audit oleh auditor atau pihak ketiga yang independen.

# BAB 5 PENUTUP

## Kesimpulan

Kesimpulan berisi hal yang diperoleh dari rumusan masalah yang dituliskan sebelumnya. Kesimpulan harus bersifat ilmiah dan tertutup. Kesimpulan adalah pembuktian bahwa tujuan dari Tugas Akhir telah tercapai. Jangan pernah menuliskan apa yang tidak pernah Anda analisis atau kerjakan sebelumnya.

## Saran

Saran berisi hal-hal baru atau hal-hal yang diperoleh penulis yang dapat memperbaiki atau mengembangkan esensi dari pembahasan. Hal umum yang dituliskan adalah pengembangan selanjutnya, saran perbaikan Tugas Akhir, saran perbaikan metode pengembangan.

# DAFTAR PUSTAKA

|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| |  |  | | --- | --- | | [1] | Emily Borom, "Study Offers Early Look at How Internet is Changing Daily Life," 2000. | | [2] | Internet World Stats. (2006) Internet World Stats: sage and Population Statistics. [Online]. HYPERLINK "http://www.internetworldstats.com/top20.htm" http://www.internetworldstats.com/top20.htm | | [3] | Jane Lubis, *Internet User Behaviour*.: McMillan Publishing, 2001. | | [4] | John Doe, *Internet Usage Within Nations*. Boston: Boston Publishing, 2000. | | [5] | Speerman Roberts, *Information System: Now and Tomorrow*. Chicago: Adventure Press, 2009. | | [6] | Dahlan Supardi, *Sistem Kerja Perpustakaan Daerah*, 15th ed. Jakarta: Gramedia, 2006. | | [7] | John Rokoko, *Pseudo-2D Hidden Markov Model*. New York: McGraw Hill, 2005. | | [8] | Mellers, "Choice and the relative pleasure of consequences," *Psychological Bulletin*, p. 5, 2000. | |  |

Catatan:

Harap diingat, bahwa masing-masing sumber yang anda gunakan dan didapatkan dari manapun juga, harus ditulis didalam bagian daftar pustaka ini. Demikian pula setiap item yang ada pada bagian daftar pustaka telah pernah dirujuk dalam bab-bab sebelumnya.

# LAMPIRAN

**Lampiran 1
Gambar yang Terlalu Besar**

![](data:image/png;base64...)

**Lampiran 2
Scan Dokumen**

![](data:image/png;base64...)
