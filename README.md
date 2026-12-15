# Tasty Finds

Flutter ile geliştirdiğim bir tarif keşif uygulaması.
Tarifler DummyJSON Recipes API üzerinden alınır; fotoğraf,
toplam süre, zorluk ve puan bilgileriyle listelenir.

## Kullanılan Teknolojiler

- **Flutter / Dart:** Uygulama geliştirme
- **Dio:** HTTP istekleri ve API iletişimi
- **Flutter Riverpod:** Durum yönetimi ve bağımlılıkların sağlanması

## Mimari

Projede **dosya türlerine göre klasör düzeni ve MVVM yaklaşımı** kullanılıyor.

- **Model:** Tarif verilerini temsil eder ve JSON dönüşümlerini yapar.
- **Service:** API’ye istek gönderir ve tarifleri getirir.
- **Providers:** Dio ve RecipeService gibi bağımlılıkları oluşturur
  ve ihtiyaç duyan yapılara sağlar.
- **ViewModel:** Tarifleri yükler; Riverpod üzerinden yüklenme,
  veri ve hata durumlarını sunar.
- **View:** Güncel duruma göre ekranı oluşturur.
- **Widgets:** Tarif kartı ve bilgi kutusu gibi tekrar kullanılan
  arayüz bileşenlerini içerir.

Mevcut yapıda ViewModel doğrudan Service’i kullanır.

## Klasör Yapısı

```text
lib/
├── core/
│   ├── constants/
│   ├── network/
│   └── theme/
├── models/
├── services/
├── providers/
├── viewmodels/
├── views/
│   ├── discover/
│   ├── recipe_detail/
│   ├── favorites/
│   └── navigation/
├── widgets/
└── main.dart
```

- **core/network:** Ortak Dio yapılandırması
- **core/constants:** Sabit arayüz metinleri
- **core/theme:** Açık ve koyu tema ayarları
- **models:** Tarif ve sayfalama verilerini temsil eden modeller
- **services:** API iletişimi
- **providers:** Servis bağımlılıkları ve ortak favori durumu
- **viewmodels:** Tarif yükleme ve arama durumunun yönetimi
- **views:** Keşfet, tarif detayı, favoriler ve alt menü ekranları
- **widgets:** Ortak tarif kartı ve bilgi kutusu bileşenleri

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

Bu proje, API entegrasyonu,Riverpod ile durum yönetimi
ve MVVM yapısı üzerine çalışılmıştır.

Kaynaklar arasında Veli Bacık’ın Flutter eğitimleri ve
resmî dokümantasyonlar bulunmaktadır.

OpenAI Codex’te kod inceleme, hata çözümleme,
bazı kodların oluşturulması ve düzenlenmesi konularında
destek alınmıştır.


## Proje Durumu

Geliştirme devam ediyor. API’den tarif listeleme akışı tamamlandı;
arama, filtreleme, tarif detayı ve kalıcı favoriler gibi özellikler
aşamalı olarak eklenecek.
