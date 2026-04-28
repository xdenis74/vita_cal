# REVENUECAT_SETUP.md
## Calora Ai — Configurare RevenueCat + In-App Purchases

> **De ce apare Error 23?**  
> RevenueCat aruncă CONFIGURATION_ERROR (code 23) când nu există niciun produs
> configurat în dashboard. Pe simulator acest error apărea ca alert nativ urât.
> **Fix aplicat în cod:** aplicația verifică acum `getOfferings()` înainte de a
> deschide paywall-ul și afișează un dialog frumos în loc de alert SDK.

---

## Checklist — pași obligatorii înainte de TestFlight/App Store

### 1. App Store Connect → Subscriptions

- [ ] Mergi la [App Store Connect → My Apps → Calora Ai → Monetization → Subscriptions](https://appstoreconnect.apple.com)
- [ ] Creează **Subscription Group**: `Calora Ai Pro`
- [ ] Adaugă produs lunar:
  - **Reference Name:** `Calora Ai Pro Monthly`
  - **Product ID:** `calora_pro_monthly` *(sau ce ai deja în RevenueCat)*
  - **Duration:** 1 Month
  - **Price:** alege tier (ex: Tier 3 = ~9.99 USD)
  - **Free Trial:** 7 days (opțional)
  - **Localizare RO:** Titlu `Calora Ai Pro`, Descriere `Acces complet la toate funcțiile premium`
- [ ] (Opțional) adaugă produs anual: `calora_pro_annual` — Tier 25 (~79.99 USD), Duration 1 Year
- [ ] Status produs: **Ready to Submit** sau **Approved**
- [ ] Adaugă screenshot pentru App Review (orice screenshot din paywall)

### 2. RevenueCat Dashboard

- [ ] Mergi la [app.revenuecat.com](https://app.revenuecat.com) → Calora Ai (iOS app)
- [ ] **Products tab** → Add product:
  - Identifier: `calora_pro_monthly` *(identic cu App Store Connect)*
  - Store: App Store
- [ ] (Dacă ai anual) adaugă și `calora_pro_annual`
- [ ] **Entitlements tab** → `Calora Ai Pro` → atașează ambele produse
- [ ] **Offerings tab** → `default` offering → Add package:
  - Package: Monthly (`$rc_monthly`) → produs: `calora_pro_monthly`
  - (Opțional) Annual (`$rc_annual`) → produs: `calora_pro_annual`
- [ ] Salvează și verifică că offering-ul `default` e activ

### 3. Testare pe device fizic (Sandbox)

- [ ] **App Store Connect → Users and Access → Sandbox → Testers** → adaugă un Apple ID nou dedicat testării (ex: `test.calora@gmail.com`)
- [ ] Pe iPhone fizic: **Settings → App Store → Sandbox Account** → loghează-te cu sandbox tester-ul
- [ ] Instalează app-ul din TestFlight sau direct cu Xcode
- [ ] Apasă „Activează Premium" — trebuie să apară paywall-ul RevenueCat cu prețul real
- [ ] Confirmă achiziția sandbox (nu se taxează bani reali)
- [ ] Verifică că badge-ul Pro apare în profil

### 4. (Opțional) StoreKit Configuration pentru simulator

Dacă vrei să testezi paywall-ul **pe simulator** fără App Store Connect:
1. Xcode → File → New → File → StoreKit Configuration File → `Calora.storekit`
2. Adaugă subscription cu Product ID identic cu cel din RevenueCat
3. Edit Scheme → Run → Options → StoreKit Configuration → `Calora.storekit`
4. Pe simulator va simula achiziția local

---

## Erori frecvente

| Eroare | Cauza | Fix |
|---|---|---|
| Error 23 (CONFIGURATION_ERROR) | Niciun produs configurat în RevenueCat | Urmează pașii 1 + 2 de mai sus |
| Offerings empty | Produs adăugat în ASC dar nu în RevenueCat | Verifică RevenueCat → Products tab |
| Purchase failed | Sandbox account nelogat | Settings → App Store → Sandbox Account |
| Invalid product identifier | Product ID diferit între ASC și RevenueCat | Copiază exact, fără spații |

---

*Document creat: 2026-04-28*  
*Aplicabil pentru build 1.0.0+19+*
