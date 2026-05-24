# 🌍 Country Explorer

[Rest Countries API](https://restcountries.com/) üzərindən dünyadakı ölkələr haqqında ətraflı məlumatları gətirən, vizual olaraq zəngin və performanslı Flutter tətbiqi. Layihə proqram təminatının arxitektura standartlarına tam uyğun olaraq **Clean Architecture** (Təmiz Arxitektura) prinsipləri və **BLoC/Cubit** state management pattern-i tətbiq edilərək qurulmuşdur.

---

## 🚀 Öncə çıxan Özəlliklər

* **Qlobal Ölkə Siyahısı:** Dünyadakı bütün ölkələri smooth scrolling (rəvan sürüşmə) və yüksək performansla siyahılayın.
* **Dinamik Filtr & Axtarış:** Ölkələri adlarına görə anlıq axtarın və ya qitələrə (Asiya, Avropa, Afrika, Amerika, Okeaniya) görə süzgəcdən keçirin.
* **Detal Ekranı:** Ölkələrin bayraqları, paytaxtları, rəsmi dilləri və ölkə kodları kimi geniş biznes datalarını araşdırın.
* **Rəqəm Formatlama (RegEx):** Əhali sayı (population) kimi böyük rəqəmlərin oxunurluğunu artırmaq üçün xüsusi RegEx süzgəci vasitəsilə avtomatik vergüllərlə ayrılma mexanizmi.
* **İnteraktiv Qonşu Sərhədlər:** Ölkələrin sahib olduğu landşaft qonşularına klikləyərək dərhal növbəti ölkənin detalına keçid imkanı.

---

## 🏗️ Layihə Arxitekturası və Fayl Strukturu

Tətbiq daxilində kod təkrarının qarşısını almaq, test edilə bilənliyi artırmaq və modulluğu təmin etmək üçün **Clean Architecture** modelinin 3 əsas qatı (**Data**, **Domain**, **Presentation**) tətbiq olunmuşdur:

```text
lib/
├── app/
│   └── app.dart                 # Tətbiqin əsas giriş nöqtəsi və MaterialApp marşrutları
├── core/                        # Tətbiq daxilində ortaq istifadə olunan infrastruktur
│   ├── constants/
│   │   └── api_constants.dart   # API linkləri və endpoint sabitləri
│   ├── di/
│   │   └── injection_container.dart # Get_It ilə Dependency Injection (Asılılıqların idarəsi)
│   ├── error/
│   │   └── failures.dart        # Tətbiq daxili xəta sinifləri (ServerFailure, CacheFailure)
│   ├── network/
│   │   ├── interceptors/
│   │   │   ├── error_interceptor.dart   # Qlobal şəbəkə xətalarını tutan filter
│   │   │   └── logging_interceptor.dart # Konsolda API sorğularını izləyən interceptor
│   │   └── dio_client.dart      # Dio paketinin xüsusi konfiqurasiya olunmuş müştərisi
│   ├── theme/
│   │   └── app_colors.dart      # Dizaynda istifadə olunan mərkəzi rəng palitrası
│   └── widgets/
│       └── search_bar.dart      # Ortaq istifadə edilə bilən xüsusi axtarış paneli
└── features/
    └── country/                 # Ölkə (Country) Modulu
        ├── data/                # DATA QATI: Xam məlumatların idarə edilməsi
        │   ├── datasources/
        │   │   └── country_remote_data_source.dart # API-yə birbaşa sorğu atan hissə
        │   ├── models/
        │   │   └── country_model.dart # JSON-dan gələn xam data modeli və toEntity() mapping
        │   └── repositories/
        │       └── country_repository_impl.dart # Sorğuları idarə edən və try-catch qalxanı olan icra
        ├── domain/              # DOMAIN QATI: Biznes qaydaları (Tamamilə müstəqil qat)
        │   ├── entities/
        │   │   └── country_entity.dart # UI-ın tanıdığı təmiz biznes obyekti
        │   ├── repositories/
        │   └── usecases/
        │       ├── get_countries_usecase.dart      # Ölkələri gətirmək üçün biznes ssenarisi
        │       └── get_country_detail_usecase.dart # Detalları gətirmək üçün biznes ssenarisi
        └── presentation/        # PRESENTATION QATI: İstifadəçi interfeysi və vəziyyət idarəsi
            ├── cubit/
            │   ├── country_cubit.dart # UI-dan gələn əmrləri icra edən BLoC məntiqi
            │   └── country_state.dart # Ekranın vəziyyətləri (Initial, Loading, Success, Error)
            ├── pages/
            │   ├── detail_page.dart   # Ölkənin geniş detallarını göstərən ekran
            │   └── home_page.dart     # Ana səhifə (Ölkə siyahısı və axtarış ekranı)
            └── widgets/               # Səhifələri yüngülləşdirmək üçün parçalanmış kiçik widget-lar
                ├── border_countries_section.dart
                ├── country_card_widget.dart
                ├── country_content_list.dart
                ├── country_info_section.dart
                ├── custom_app_bar.dart
                ├── detail_app_bar.dart
                ├── hero_image_banner.dart
                ├── info_tile_item.dart
                ├── random_country_fab.dart
                └── region_filter_section.dart
