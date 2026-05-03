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

## GitHub’a ilk yükleme

1. [GitHub CLI](https://cli.github.com/) kurulu olsun (`winget install GitHub.cli`).
2. Oturum: `gh auth login` (tarayıcı veya token ile giriş).
3. Proje kökünde aşağıdakilerden **birini** kullanın:
   - **Betik (önerilen):** PowerShell’de `.\scripts\github-first-push.ps1`
   - **Elle:** `gh repo create --public --source=. --remote=origin --push`  
     (`origin` zaten varsa önce `git remote remove origin` veya farklı bir remote adı seçin.)

Uzak depoyu web arayüzünde oluşturduysanız:

```powershell
git remote add origin https://github.com/KULLANICI/Turking.git
git push -u origin main
```

Push sonrası (isteğe bağlı) GitHub’daki **About** açıklaması ve konular için: `.\scripts\github-repo-metadata.ps1`

## Lisans

Bu depodaki kaynak kod [LICENSE](LICENSE) dosyasındaki koşullarla lisanslanmıştır.
