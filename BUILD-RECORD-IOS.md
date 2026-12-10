# kdp-print-toolkit-ios — iOS Build Record

Stage: BUILDING (advanced from NOT STARTED on 2026-12-08, ios-port-push-daily).

## 2026-12-08
- Capacitor 7 + SPM project scaffolded — www/ = shipped Android v1.2 flipped core (vc3; asset from app-src/assets/index.html, byte-identical to the signed v1.2 AAB/APK asset per FILING-NOTE-1.2). iOS cuts: promo-code entry REMOVED (both HTML blocks — #promo-more-wrap + #promo-pro-card — plus PROMO_SALT/PROMO_HASHES, sha256hex, promoGuard/setPromoGuard, redeemPromo, both wirePromo listeners, the renderProState promo branch + promo display lines, and the LSPROMO grant read in refreshPro; promoPro can never become true on iOS), store wording Google Play → App Store (11 occurrences). Inline JS syntax-verified with `node --check`.
- Native bridge: KdpBridgePlugin.swift + StoreKitManager.swift — fleet contract (BillingBridge {getState, refresh, buy, restore} via StoreKit 2 `pro_unlock`; AndroidBridge {setSubScreen, getInstallInfo} — getInstallInfo returns this install's first-launch time, so the paid-era grandfather leg can never trigger on iOS; every iOS install is post-flip).
- Deployment target iOS 15.0, version 1.2 (3), iPhone (TARGETED_DEVICE_FAMILY 1). Real icon (Play listing icon-512 upscaled to 1024) + 2 hue-variant alternates baked in (AppIconAlt1/Alt2 + Info.plist CFBundleAlternateIcons) + branded splash.
- Bundle ID registered via ASC API: com.mergifystudios.kdpprinttoolkit (internal ID AW5QKB879G). Profile "KDP Print Toolkit App Store" UUID cea2431b-9e66-457f-a7a2-211965b4d6d2 (profile ID 2A4CJTA4C9, ACTIVE, expires 2027-12-02) saved to the apple goal hidden_files as KDPPrintToolkit-App-Store.mobileprovision (0600). Signing: fleet Apple Distribution cert H6W82FWTPQ.
- GitHub repo merg357/kdp-print-toolkit-ios created (private) + pushed; 7 CI secrets set (same set as capno-trainer-ios); compile-proof SUCCESS — run 48072285784.
- Pricing: FREE + $0.99 pro_unlock IAP (Play parity, Dec-4 flip executed in Play Console). Listing pack prepared at appstore/listing.md (Play title parity "KDP Spine Calculator: Royalty", App Privacy = Data Not Collected). Next: ASC app record → IAP product → signed build → TestFlight → screenshots → submit.

- ASC app record CREATED 2026-12-09: **6845267900** (KDP Print Toolkit, bundle com.mergifystudios.kdpprinttoolkit) — via scripted ASC web session (tunnel route, asc_create_app_tun2.py); verified by ASC API GET /v1/apps.
