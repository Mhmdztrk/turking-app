# TÜRKİNG (Turking)

Android üzerinde kelime oyunları, renkler, hayvanlar ve benzeri etkinlikler sunan bir uygulama projesidir.

## Gereksinimler

- [Android Studio](https://developer.android.com/studio) (Arctic Fox veya üzeri önerilir)
- **JDK 17** (projede `jbr-17` ile uyumlu IDE JDK kullanımı yaygındır)
- Android SDK **API 33** (`compileSdk` / `targetSdk`)

## Projeyi çalıştırma

1. Depoyu klonlayın.
2. Android Studio ile kök klasörü açın.
3. İlk açılışta Gradle senkronizasyonunun bitmesini bekleyin.
4. `local.properties` dosyası yoksa Android Studio genelde SDK yolunu sizin için oluşturur; bu dosyayı **Git’e eklemeyin**.

Komut satırından hata ayıklama derlemesi:

```bash
.\gradlew.bat assembleDebug
```

*(Linux/macOS: `./gradlew assembleDebug`)*

## Teknik notlar

- **Gradle**: wrapper ile [Gradle 7.5](gradle/wrapper/gradle-wrapper.properties) kullanılır.
- **Uygulama kimliği**: `com.example.turking` — mağaza yayını için kendi paket adınızla değiştirmeniz gerekir.

## Lisans

Bu depodaki kaynak kod [LICENSE](LICENSE) dosyasındaki koşullarla lisanslanmıştır.
