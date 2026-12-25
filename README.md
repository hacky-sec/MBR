# MBR — Monthly Business Review

MBR, pentest projelerini ve bunlara bağlı işleri takip etmek için Türkçe bir masaüstü uygulaması.

- **Projeler** ekranından proje adı, kod, müşteri, tarih aralığı ve proje durumu ekle.
- Görevlere proje, tür, planlanan gün, teslim tarihi, saat, durum ve not ekle.
- **Bugün** ekranında bugüne planlanan görevlerin ilerlemesini gör.
- **Yaklaşan** ekranında planlanan işleri ve geciken teslimleri takip et.
- **Takvim** ekranında planlanan görevleri ve rapor/sunum teslimlerini aylık, haftalık, yıllık ve günlük görünümlerde ayrı izle.
- **Haftalık rutinler** üzerinden çarşamba yüz yüze toplantısını ve cuma iş özetini aç. Cuma kaydında o haftanın işlerinden düzenlenebilir bir rapor taslağı oluşturup kopyala.
- Proje detayında rapor ve sunum teslimlerini gör. Dosya yolunu veya web bağlantısını görevde sakla.
- **Tüm görevler** ekranında projeye, görev türüne ve duruma göre filtrele.

## Linux masaüstü uygulaması

[GitHub Releases](https://github.com/hacky-sec/MBR/releases/latest) sayfasından `mbr_1.0.0_all.deb` dosyasını indir. İndirdiğin klasörde şu komutu çalıştır:

```sh
sudo apt install ./mbr_1.0.0_all.deb
```

Ardından Ubuntu uygulama aramasından **MBR**’yi aç. Paketi kaldırmak için `sudo apt remove mbr` kullanabilirsin.

### Kaynak koddan çalıştırma

Ubuntu veya Debian’da bağımlılıkları kurup uygulamayı doğrudan açabilirsin.

```sh
sudo apt install python3-gi gir1.2-gtk-3.0 gir1.2-webkit2-4.1
git clone https://github.com/hacky-sec/MBR.git
cd MBR
./MBR
```

ZIP indirdiysen `MBR`, `index.html` ve `mbr-logo.png` dosyalarını aynı klasörde tut. Gerekirse `chmod +x MBR` komutuyla başlatıcıya çalıştırma izni ver.

Masaüstü uygulaması verileri varsayılan olarak `~/.local/share/mbr` altında saklar. Önceki sürümden kalan görevler aynı depolama alanından alınır. Daha önce görevlerde kullanılan proje adları **Projeler** ekranında görünür.

## Tarayıcı ve GitHub Pages

Tarayıcıda `index.html` dosyasını açabilirsin. GitHub Pages için `index.html` ve `mbr-logo.png` dosyalarını deponun kökünde yayımla. Uygulama verileri açıldığı adrese ve tarayıcı profiline göre ayrı saklanır.

## English quick start

MBR is a Turkish-language, single-user project and task tracker for penetration-testing work. It tracks planned work, report and presentation deadlines, notes, and task status. The calendar offers day, week, month, and year views.

On Ubuntu, download the `.deb` from [GitHub Releases](https://github.com/hacky-sec/MBR/releases/latest) and install it with `sudo apt install ./mbr_1.0.0_all.deb`. Open **MBR** from the application menu. You can also run it from source or open `index.html` in a browser. Data stays in the local desktop or browser profile.

To build the Debian package from source, run `./packaging/build-deb.sh 1.0.0 dist` from the repository root.
