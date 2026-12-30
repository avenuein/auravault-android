# AuraVault — Android Phone App Project

This package converts your **AuraVault Investment, Fixed Deposit & Savings Suite** into a ready-to-build **native Android Studio app** (`com.auravault.app`).

## What's Included
- Complete Android Studio project (`Gradle 8.7.2`, `compileSdk 35`, `minSdk 24` / Android 7.0+)
- **Mobile-optimized AuraVault UI** inside `app/src/main/assets/www/index.html`:
  - Native-style **Bottom Navigation Bar** (Client: Home, Savings, FD, Withdraw, Ledger; Admin: Home, Queue with live badge, Clients, FDs, More)
  - Safe-area inset support and touch-friendly controls (`viewport-fit=cover`)
  - Dark Obsidian edge-to-edge status and navigation bars
- **Native Android Bridge (`AndroidBridge`)**:
  - Exports **CSV Ledgers** and **JSON Backups** straight to `Downloads/AuraVault/` on the phone
  - Native Android **file picker** wired to **Restore Backup (JSON)**
  - Subtle **haptic feedback** on navigation taps
  - Smart **Back button** handling (closes modals/drawer → returns to Home → double-tap to exit)
- Adaptive vector + PNG launcher icons (`mdpi` to `xxxhdpi`)
- Bonus **PWA support** (`manifest.json` + `sw.js`) inside `app/src/main/assets/www/`

## How to Build the Installable `.apk`
1. Install **[Android Studio](https://developer.android.com/studio)** (free).
2. Unzip `AuraVault-Android-App.zip` and open the `AuraVaultAndroid` folder in Android Studio (**File → Open**).
3. Wait for Gradle Sync to finish automatically.
4. Go to **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
5. Click **locate** when the build completes to get `app-debug.apk`.
6. Copy `app-debug.apk` to your Android phone and tap it to install (allow *Install unknown apps* if prompted).

## Important Notes
- **Internet required on first load:** The app currently loads Tailwind CSS, Chart.js, Lucide icons, and the Inter font from CDN inside the WebView.
- **Data persistence:** All client accounts, FDs, deposits, withdrawals, and interest logs are saved locally on the device via WebView `localStorage`. Use **Admin → Backup & Data → Backup Data (JSON)** to move data between devices.
