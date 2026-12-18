# Tasty Finds

Flutter ile geliştirdiğim bir tarif keşif uygulaması.
Tarifler DummyJSON Recipes API üzerinden alınır; fotoğraf,
toplam süre, zorluk ve puan bilgileriyle listelenir.

## Kullanılan Teknolojiler

- **Flutter / Dart:** Uygulama geliştirme
- **Dio:** HTTP istekleri ve API iletişimi
- **Flutter Riverpod:** Durum yönetimi ve bağımlılıkların sağlanması
- **SharedPreferencesAsync** favorileri ve tema tercihini yerel olarak saklar.

## Mimari

Projede **dosya türlerine göre klasör düzeni ve MVVM yaklaşımı** kullanılıyor.

- **Model:** Tarif verilerini temsil eder ve JSON dönüşümlerini yapar.
- **Service** API’den tarifleri getirir, favorileri ve tema tercihini yerel depodan okur ve kaydeder.
- **Providers** Dio ve servis bağımlılıklarını sağlar, favori ve tema durumunu yönetir.
- **ViewModel** tarifleri yükler, arama metnine göre filtreler ve Riverpod üzerinden yüklenme, veri ve hata durumlarını sunar.
- **View:** Güncel duruma göre ekranı oluşturur.
- **Widgets:** Tarif kartı ve bilgi kutusu gibi tekrar kullanılan
  arayüz bileşenlerini içerir.

Mevcut yapıda ViewModel doğrudan Service’i kullanır.

## Klasör Yapısı

```text
lib/
├── core/
├── models/
├── services/
├── providers/
├── viewmodels/
├── views/
│   ├── discover/
│   │   └── widgets/
│   ├── recipe_detail/
│   │   └── widgets/
│   ├── favorites/
│   └── navigation/
├── widgets/
└── main.dart
```

- **core/network:** Ortak Dio yapılandırması
- **core/constants:** Sabit arayüz metinleri
- **core/theme:** Açık ve koyu tema ayarları
- **models:** Tarif verilerini temsil eden modeller
- **services:** API iletişimi ve yerel depolama
- **providers:** Servis bağımlılıkları, favori ve tema durumu
- **viewmodels:** Tarif yükleme ve arama durumunun yönetimi
- **views:** Keşfet, tarif detayı, favoriler ve alt menü ekranları
- **widgets:** Ortak tarif kartı ve bilgi kutusu bileşenleri

Tema düğmesi Keşfet ekranının, malzeme listesi ve hazırlama adımları ise tarif detay ekranının kendi `widgets/` klasöründe bulunur.

## Veri Kaynağı

Tarifler [DummyJSON Recipes API](https://dummyjson.com/docs/recipes)
üzerinden alınmaktadır.

Uygulama arayüzü ve tarif içerikleri İngilizcedir.

## Kurulum

Bilgisayarınızda Flutter SDK kurulu olmalıdır.
Proje klasöründe aşağıdaki komutları çalıştırın:

```bash
flutter pub get
flutter run
```

## Kaynaklar ve Yapay Zekâ Desteği

Bu projede API entegrasyonu, Riverpod ile durum yönetimi
ve MVVM yapısı üzerine çalıştım.

Kaynaklar arasında Veli Bacık’ın Flutter eğitimleri ve
resmî dokümantasyonlar bulunmaktadır.

OpenAI Codex’te kod inceleme, hata çözümleme,
bazı kodların oluşturulması ve düzenlenmesi konularında
destek alınmıştır.

## Proje Durumu

 Uygulamada şu özellikler kullanılabiliyor.

- Keşfet ekranında API’den gelen tarifleri listeleme ve tarif adına göre arama
- Tarif detayında malzemeleri ve numaralı hazırlama adımlarını görüntüleme
- Tarifleri favorilere ekleme, favorilerden çıkarma ve favorileri yerel olarak saklama
- Açık ve koyu tema arasında geçiş yapma ve tema tercihini yerel olarak saklama
