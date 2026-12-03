# Marmara SBF Kütüphanesi & Düşünce Kürsüsü — Çalışma Günlüğü ve Yol Haritası

Bu belge, projenin gelişim sürecini, alınan mimari kararları, eklenen özellikleri ve gelecek dönem planlarını kayıt altında tutmak amacıyla oluşturulmuştur. GitHub deposunda her zaman güncel kalacak şekilde saklanır.

---

## 📌 Çalışma Oturumu: 05 Ekim 2026
- **Geliştirici:** Marmara SBF Geliştirme Ekibi
- **Odak Alanı:** Topluluk Katılımı, Sınav Dayanışması, Yorum Sistemi, Mahlas Desteği ve Oyunlaştırma (Gamification)
- **Durum:** ✅ Başarıyla Tamamlandı ve Test Edildi (`server.js` & `app.js` hatasız)

---

## 🚀 Bu Oturumda Hayata Geçirilen Özellikler

### 1. "Sınav Notları & Ders Kaynak Havuzu" (`tab-content-exam-notes`)
Öğrencilerin vize ve final dönemlerinde fakülteye ve kütüphaneye akın etmesini sağlayan kolektif sınav arşivi.
- **Fakülteye Özel Filtreler:**
  - **Bölüm:** Siyaset Bilimi ve Kamu Yönetimi (TR/FR), Uluslararası İlişkiler (EN), İktisat, Yerel Yönetimler, Ortak Dersler.
  - **Ders & Hoca:** Ders kodu (örn: `POL201`, `ULI305`, `KAM203`), ders adı ve dersi veren hoca adı ile anlık arama.
  - **Dönem & Tür:** *Vize Özeti*, *Final Özeti*, *Çıkmış Sorular*, *Ders Notu*, *Hoca Okuma Listesi (Syllabus)*.
  - **Sınıf:** 1., 2., 3. ve 4. Sınıf filtreleri.
- **Çift Formatlı Kaynak:**
  - Siteden doğrudan okunabilir kavram haritası / özet metni.
  - Harici Google Drive, OneDrive veya PDF indirme linki.
- **"Faydalı Buldum (+1)" Oylama Sistemi:**
  - Öğrencilerin kaliteli ve güvenilir notları öne çıkarmasını sağlayan upvote sistemi.
- **Modallar:**
  - `modal-exam-note-add`: Ders Notu / Kaynak Paylaş formu.
  - `modal-exam-note-read`: Detaylı not okuma ve bulut indirme modalı.

### 2. Öğrenci Yazıları İçin Yorum & Tartışma Sistemi
- `modal-article-read` modalı altına entegre edilen modern yorum akışı.
- Öğrencinin adı, bölümü ve zaman damgasıyla doğrudan akademik tartışmaya katılımı.
- Yazarın kendi yorumunu silebilmesi, yöneticinin ise moderasyon amaçlı silebilmesi.
- Ana kartlarda beğeni ve okunmanın yanında yorum balonu ve dinamik sayaç (`<i data-lucide="message-square"></i>`).

### 3. İsim Revizyonu: "Öğrenci Yazıları & Düşünceler" (Acemi Eserler)
- "Kulüp Yazıları & Makaleler" gibi bürokratik isimler yerine öğrencideki yazma çekingenliğini kıran **"Öğrenci Yazıları & Düşünceler"** başlığı seçildi.
- Slogan: *"Marmara SBF Düşünce Kürsüsü • Öğrenci Yazıları & Acemi Eserler"*.

### 4. Güvenli Mahlas (Takma İsim) Sistemi
- **Kapsam:** Yazı gönderirken, yorum yaparken ve ders notu paylaşırken `[x] Mahlas (Takma İsim) ile Yayınla` opsiyonu.
- **Güvenlik Dengesi:** Okuyucular ve ziyaretçiler sadece mahlası görür (örn: *Mülkiyeli 2024*, *SBF'li Düşünür*). Ancak veritabanında yazarın gerçek kimliği (`authorStudentNumber`) saklanır; böylece trollük, hakaret veya kötü niyetli içerik durumunda admin panelinden kimlik denetlenebilir.

### 5. Öğrenci Başarı Rozetleri (Gamification)
Sağ üstteki profil alanına tıklandığında açılan `modal-user-profile` üzerinde dinamik rozetler:
1. 🧭 **Kütüphane Kaşifi:** Doğrulanmış üye olan tüm öğrencilere.
2. 📖 **Kitap Kurdu:** Kütüphaneden en az 2 kitap ödünç alıp okuyan öğrenci.
3. ✍️ **Genç Kalem:** Kürsüde en az 1 orijinal yazısı yayınlanan yazar.
4. 💡 **Fikir Mimarı:** Yazıları toplam 3+ beğeni alan düşünür.
5. 🎓 **Not Kahramanı:** Ders notu paylaşıp en az 5 öğrenciye faydalı olan dayanışmacı.
6. 🔖 **Kürsü Küratörü:** İstek kitap bildirip o kitabı kütüphaneye kazandıran öğrenci.

### 6. "Ayın Kitabı & Münazara Köşesi"
- Öğrenci Yazıları sekmesinin tepesinde yer alan ortak okuma çemberi.
- **Ekim Ayı Eseri:** Cemil Meriç — *"Bu Ülke"*.
- **Münazara Konusu:** Doğu-Batı sentezi ve Türk aydınının sorumluluğu.

### 7. Görsel ve Tasarım Düzeltmeleri
- İstek Kitaplar tablosundaki durum rozetinin dar ekranda "Temin" ve "Ediliyor" şeklinde iki satıra bölünmesi hatası `whitespace-nowrap min-w-[130px]` sınıflarıyla tamamen giderildi.

---

## 💡 Gelecek Yol Haritası ve Fikir Havuzu (Roadmap)

İlerleyen günlerde sisteme eklenecek yüksek etkili özellikler:

1. **"Eksik Not Aranıyor / Not İsteği" (Bounty Board):**
   - *"Arkadaşlar Çarşamba günkü İktisat Politikası dersinde hoca tahtaya ne yazdı, notu olan var mı?"* şeklinde talep açılması.
   - Notu ilk yükleyen öğrenciye *"Hızır Rozeti"* verilmesi.
2. **"Hoca Onaylı / Asistan Doğrulamalı Not" Rozeti:**
   - Üst sınıflar veya dersin asistanı/hocası tarafından incelenip onaylanmış notlara yeşil *"Doğrulanmış / Eksiksiz Özet"* rozeti eklenmesi.
3. **"Vize Öncesi Tek Tıkla Dönemlik Not Paketi (.ZIP)":**
   - Vize haftasından 3 gün önce, ilgili sınıfın tüm ders notlarının tek tıkla topluca indirilmesi.
4. **Sınav Geri Sayım Sayacı & Vize Takvimi:**
   - SBF vize haftası yaklaştığında gün sayacı ve o günkü sınav dersinin notlarının ana sayfada parlatılması.

---

## 🛠️ GitHub Senkronizasyon & Değişen Dosyalar Rehberi

### Bu Oturumda Değiştirilen Çekirdek Dosyalar:
1. `server.js`:
   - `examNotes` ve `monthlyTopic` veritabanı okuma/yazma entegrasyonu.
   - `POST /api/exam-notes`, `POST /api/exam-notes/:id/helpful`, `POST /api/exam-notes/:id/download`, `DELETE /api/exam-notes/:id` uç noktaları.
   - `POST /api/articles` ve `POST /api/articles/:id/comments` için `usePseudonym` desteği.
2. `data/library.json`:
   - Örnek SBF ders notları (`POL201`, `ULI305`, `KAM203`).
   - Yorumlu örnek makaleler ve Ekim ayı münazara konusu.
3. `public/index.html`:
   - `tab-content-exam-notes` (Sınav Notları sekmesi).
   - `modal-exam-note-add`, `modal-exam-note-read`, `modal-user-profile` modalları.
   - Mahlas seçim kutucukları ve "Ayın Kitabı" banner'ı.
4. `public/js/app.js`:
   - TR / FR / EN çevirileri.
   - Not listeleme, arama, filtreleme, indirme takibi ve faydalı oylama işlevleri.
   - Profil rozetlerinin istatistiklere göre dinamik hesaplanması.
5. `README.md`:
   - Güncellenen sistem tanıtımı ve özellik listesi.
6. `CALISMA-GUNLUGU-VE-YOL-HARITASI.md`:
   - Bu kapsamlı çalışma günlüğü ve mimari kayıt belgesi.

---

### 📦 GitHub'a Yükleme (Commit & Push) Adımları

Eğer bilgisayarınızda Git yüklüyse veya GitHub Desktop kullanıyorsanız aşağıdaki adımları izleyebilirsiniz:

```bash
# 1. Değişen dosyaları kontrol edin
git status

# 2. Tüm güncellenen dosyaları ekleyin
git add server.js data/library.json public/index.html public/js/app.js README.md CALISMA-GUNLUGU-VE-YOL-HARITASI.md

# 3. Anlamlı bir commit mesajıyla kaydedin
git commit -m "feat: SBF sinav not havuzu, yorum sistemi, mahlas ve basari rozetleri eklendi"

# 4. GitHub'a gönderin
git push origin main
```

*(Not: Eğer GitHub Desktop uygulamasını kullanıyorsanız, programı açtığınızda sol tarafta bu 6 dosyanın otomatik olarak seçili olduğunu görürsünüz. Alt kısımdaki kutucuğa yukarıdaki commit mesajını yazıp "Commit to main" ve ardından "Push origin" butonuna basmanız yeterlidir.)*

---

### 🔄 Sistemi Yenileme ve Çalıştırma

- **Yerel Başlatma:**
  ```bash
  node server.js
  # veya proje kök dizinindeki baslat.bat dosyasına çift tıklayın
  ```
- **Canlı Link (Cloudflare Tüneli ile telefondan/arkadaşlarla test):**
  ```bash
  canli-link-baslat.bat
  ```
- **Tarayıcı Yenileme:**
  Arayüzde yapılan JavaScript ve CSS değişikliklerini anında görmek için tarayıcıda `Ctrl + F5` (önbelleksiz yenileme) yapmanız yeterlidir.

---

## 📌 Çalışma Oturumu: 06 Ekim 2026
- **Geliştirici:** Marmara SBF Geliştirme Ekibi
- **Odak Alanı:** KVKK & Çerez Hukuki Uyumluluğu, Giriş Ekranı Temizliği, Çift Admin Onayı (Dual Authorization) ve Şifre Değiştirme Mimarisi
- **Durum:** ✅ Başarıyla Tamamlandı ve Test Edildi

### Hayata Geçirilen Özellikler:
1. **6698 Sayılı KVKK ve Çerez (Cookie) Aydınlatma Bildirimi:**
   - Sayfa altına sabitlenen modern, estetik onay çubuğu (`#kvkkConsentBanner`).
   - Yalnızca zorunlu teknik oturum çerezleri (`sbf_token`, `sbf_lang`) kullanıldığı, ticari reklam/izleme çerezi barındırılmadığı açıkça deklare edildi.
   - Onay tercihi `localStorage` içine kaydedilerek (`sbf_kvkk_accepted`) bir kez kabul eden kullanıcının tekrar rahatsız edilmesi engellendi.
   - Kapsamlı 7 maddelik "Aydınlatma Metni & Haklar" modalı (`#modal-kvkk-info`) Türkçe, Fransızca ve İngilizce (TR/FR/EN) tam dil desteğiyle eklendi.
   - Sayfa altına eklenen kurumsal Footer ile hem KVKK Aydınlatma Metni'ne kalıcı erişim hem de çerez ayarlarını yeniden çağırma (`resetAndShowKvkk()`) sağlandı.
2. **Giriş Ekranı İpuçlarının Temizlenmesi:**
   - `modal-login` ekranında yer alan demo giriş bilgileri kutucuğu kaldırıldı ve placeholder'lar nötr hale getirildi (`Öğrenci No veya Yönetici Adı`).
3. **Öğrenci ve Adminler İçin Şifre Değiştirme (`POST /api/auth/change-password`):**
   - Sağ üstteki profil alanına tıklandığında açılan `modal-user-profile` penceresine "🔒 Hesap Güvenliği & Şifre Değiştir" formu entegre edildi.
   - Hem öğrenciler hem adminler mevcut şifrelerini doğrulayarak en az 4 karakterli yeni şifre belirleyebilir.
4. **Çift Admin Onayı (Dual Authorization / 4-Eyes Principle) ile Yönetici Masası:**
   - Admin menüsüne `Yönetici Masası` (`tab-content-admin-team`) sekmesi eklendi.
   - Sistemde birden fazla yönetici olduğunda, yeni bir admin tanımlama veya mevcut adminin yetkisini kaldırma işlemi **2 Yöneticinin Ortak Onayı** havuzuna düşer ve ikinci yönetici onayladığında yürürlüğe girer.

---

## 📌 Çalışma Oturumu: 07 Ekim 2026 (Dinamik Tahsis ve Akademisyen Revizyonu)
- **Geliştirici:** Marmara SBF Geliştirme Ekibi
- **Odak Alanı:** Hocanın Talebi Doğrultusunda Dinamik Kitap Tahsis Sistemi (Min 1 - Max 8 Gün), Akademisyen Günübirlik Ödünç Opsiyonu ve Akıllı Yoğunluk Analiz Modalı
- **Durum:** ✅ Başarıyla Tamamlandı ve Test Edildi

### Hayata Geçirilen Özellikler:
1. **Dinamik Kitap Tahsis Algoritması (Min 1 - Max 8 Gün):**
   - Sabit 14/15 gün ödünç modeli tamamen kaldırılarak yerine stok, kopya oranı ve geçmiş talep yoğunluğunu hesaba katan akıllı algoritma getirildi.
   - **Kritik Talep (1-2 Gün):** Tek nüsha veya rafta son 1 kopya kalmış, geçmişte sık talep görmüş kitaplar için süre daraltıldı.
   - **Yüksek Talep (3 Gün):** Rafta az kopya kalmış kitaplar.
   - **Orta Talep (5 Gün):** Standart sirkülasyondaki kitaplar.
   - **Normal Talep (8 Gün):** Rafta bol kopyası bulunan kitaplar için tavan süre (Maksimum 8 gün).
2. **Akademisyen & Hoca Özel Seçeneği: Günübirlik / Aynı Gün Tahsis:**
   - Öğretim üyeleri ve asistanlar için ders anlatımı ve kaynak incelemesinde kullanılmak üzere "Aynı Gün Teslim (Günübirlik - 0 Gün)" seçeneği eklendi.
   - Kitap günlerce öğrenciden koparılmadan gün sonunda raftaki yerine dönmesi sağlandı.
3. **Akıllı Ödünç Verme Modalı (`modal-issue`):**
   - Kitap ve üye seçildiği anda canlı olarak çalışan Yoğunluk & Talep Analiz Kartı (`#issue-book-demand-card`).
   - Sistem önerisi, hızlı gün butonları (1G, 2G, 3G, 5G, 8G), slider ve canlı teslim tarihi önizlemesi.
   - Akademisyen seçildiğinde otomatik beliren mor vurgulu "Günübirlik Tahsis" kartı ve tek tıkla seçim.
4. **Katalog ve Ödünç Tablosu Görsel İpuçları:**
   - Kitap kataloğunda her kitabın stok durumunun altında renkli dinamik tahsis etiketi (örn: `Kritik: 1-2 Gün`, `Dinamik: 8 Gün`).
   - Ödünç listesinde ve öğrenci ekranında günübirlik alınan kitaplara özel "Günübirlik (Bugün Teslim)" etiketi.

---

## 📌 Çalışma Oturumu: 27 Ekim 2026 (Excel/CSV Toplu Kitap Yükleme & Kesin 7 Gün Dinamik Ödünç Kuralı)
- **Geliştirici:** Marmara SBF Geliştirme Ekibi
- **Odak Alanı:** Fakülte envanterinin Excel veya CSV dosyasından toplu sisteme aktarılması ve ödünç süresinin hem öğrenciler hem akademisyenler için istisnasız **maksimum 7 gün** (dinamik ve günübirlik seçenekli) olarak kesinleştirilmesi.
- **Durum:** ✅ Başarıyla Tamamlandı ve Test Edildi

### Hayata Geçirilen Özellikler:

1. **Excel & CSV Toplu Kitap Yükleme Sistemi (Fakülte Envanteri Entegrasyonu):**
   - **Frontend:**
     - Kitap Kataloğu yönetim çubuğuna yalnızca adminlerin görebildiği yeşil renkli **"Excel/CSV Toplu Yükle"** butonu (`#btnAdminBatchImport`) ve kapsamlı yükleme modalı (`#modal-batch-import`) eklendi.
     - **SheetJS (xlsx 0.18.5) CDN Entegrasyonu:** `.xlsx` ve `.xls` dosyaları doğrudan istemci tarafında taranarak satırlara dökülür.
     - **Akıllı CSV Ayrıştırıcı:** Ayraçları (noktalı virgül `;`, virgül `,` veya sekme `\t`) otomatik sezerek UTF-8 ve Windows-1254 Türkçe karakter kodlamalarını çözer.
     - **Örnek Şablon İndirme:** Yöneticilerin hata yapmaması için tek tıkla **Excel Şablonu (.xlsx)** ve **CSV Şablonu (.csv)** üretip indiren `downloadBatchTemplate()` fonksiyonu sağlandı.
     - **Esnek Sütun Haritalandırma:** Fakültenin Excel listesindeki olası tüm başlık alternatiflerini tanır:
       - *Başlık:* `Kitap Adı`, `Eser Adı`, `Kitap`, `Başlık`, `Title`
       - *Yazar:* `Yazar`, `Yazarı`, `Author`, `Müellif`
       - *Kategori:* `Kategori`, `Tür`, `Disiplin`, `Alan`
       - *Dil:* `Dil`, `Language` (Türkçe, Français, English standartlaştırılır)
       - *Raf:* `Raf`, `Konum`, `Yer No`, `Shelf`
       - *Adet:* `Adet`, `Kopya Sayısı`, `Miktar`, `TotalCopies` (Varsayılan 1)
     - **Canlı Önizleme Tablosu:** Yükleme öncesinde ilk 50 kitabı tablo halinde gösterir, toplam kitap sayısını doğrular ve onay butonuyla backend'e fırlatır.
   - **Backend (`POST /api/books/batch`):**
     - Sadece aktif admin oturumuyla çalışır (`verifyToken` + `req.user.role === 'admin'`).
     - Gelen kitap dizisini doğrular; mevcut kütüphanede aynı isim ve yazara sahip kitap varsa kopya adedini (`totalCopies` ve `availableCopies`) otomatik artırır.
     - Yeni kitaplar için benzersiz ID, kategori, dil ve raf bilgileriyle envantere kaydeder.
     - `data/library.json` veritabanına tek seferde atomic olarak kaydeder.

2. **Kesin ve Eşit Dinamik Ödünç Süresi: Kesinlikle Maksimum 7 Gün (Öğrenci & Hoca):**
   - **Kural:** Kütüphanedeki hiçbir üye (öğrenci, araştırma görevlisi veya profesör/akademisyen) için ödünç alma süresi **7 günü geçemez**.
   - **Backend Denetimi:** `server.js` içindeki `calculateDynamicLoanDays()` ve `POST /api/loans/issue` rotalarında üst tavan hard-ceiling olarak **7 gün** ile mühürlendi. 7 günden fazla gelen her istek otomatik olarak 7 güne indirilir veya reddedilir.
   - **Dinamik Yoğunluk Mantığı:**
     - *Kritik Talep (Rafta 1 kopya veya %25 altı stok):* Dinamik öneri **2-3 Gün**.
     - *Orta Talep (Rafta 2 kopya veya %50 altı stok):* Dinamik öneri **5 Gün**.
     - *Dengeli Envanter:* Standart **7 Gün (Yasal Tavan Süre)**.
   - **Günübirlik Seçenek (0 Gün):** Fakülte içi seminer veya derste kullanım için kitap gün sonu teslim edilmek üzere "Günübirlik" olarak da verilebilir.
   - **Arayüz:** Hızlı seçim butonları (0 Günübirlik, 1G, 2G, 3G, 5G, 7G Max) ile tam etkileşimli ödünç verme kartı. Eski 15/30 günlük statik seçenekler tamamen tasfiye edildi.


