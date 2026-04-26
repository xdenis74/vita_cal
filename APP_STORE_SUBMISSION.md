# APP_STORE_SUBMISSION.md
## Calora Ai — Build 19 (1.0.0+19)
> Checklist + copy for App Store Connect. Items marked **[DENIS]** require manual action.

---

## 1. App Identity

| Field | Value |
|---|---|
| **App Name** | Calora Ai |
| **Bundle ID** | `com.denis.vitacal` |
| **Version** | 1.0.0 |
| **Build** | 19 |
| **SKU** | `calora-ai-1` *(pick any unique string)* |
| **Primary Language** | Romanian |
| **Primary Category** | Health & Fitness |
| **Secondary Category** | Food & Drink |

---

## 2. Metadata Copy

### App Subtitle (30 chars max)
```
Tracker calorii cu AI
```

### Promotional Text (170 chars max — shown above description, can change without review)
```
Noul sezon al sănătății tale începe acum. Scanează mâncarea cu AI, urmărește-ți scorul de longevitate și construiește obiceiuri care durează.
```

### Description (4000 chars max)
```
Calora Ai este cel mai simplu mod de a-ți urmări nutriția — fotografiezi mâncarea, iar AI-ul face tot restul.

🍽 URMĂRIRE CU AI
Fotografiați orice masă și AI-ul identifică instant caloriile, proteinele, carbohidrații și grăsimile. Nicio tastare manuală necesară.

💪 SCOR DE LONGEVITATE
Un scor holistic calculat zilnic din nutriție, hidratare, somn, mișcare și recuperare — inspirat din cercetarea privind longevitatea.

📊 RAPOARTE LUNARE
Vizualizează-ți progresul lunar: streak-uri, medie calorii, distribuție macronutrienți, zile consecutive de loggare.

🥗 REȚETE SĂNĂTOASE
Explorează sute de rețete cu valori nutriționale exacte. Salvează favoritele și încearcă-le când vrei.

🏋 WELLNESS & MIȘCARE
Exerciții zilnice, antrenamente personalizate și completare cu streak — pentru un stil de viață activ.

💧 HIDRATARE
Urmărește consumul de apă zilnic și primești remindere prietenoase.

🔔 NOTIFICĂRI INTELIGENTE
Calora Ai învață când mănânci și trimite remindere la momentul potrivit, fără să deranjeze.

📱 DESIGN PREMIUM
Interfață iOS nativă, dark mode, animații fluide — construit cu atenție la detalii.

---
Abonament Calora Ai Pro:
Calora Ai Pro este disponibil ca abonament lunar. Abonamentul se reînnoiește automat dacă nu dezactivezi auto-reînnoirea cu cel puțin 24 de ore înainte de data reînnoirii. Prețul abonamentului depinde de regiunea ta. Gestionează sau anulează abonamentul din Setări → ID Apple → Abonamente.
```

### Keywords (100 chars max, comma-separated)
```
calorii,tracker,nutritie,dieta,ai,sanatate,longevitate,fitness,retete,slabire,masa,macro,wellness
```
*(Note: 94 chars — within limit)*

### What's New (4000 chars max)
```
Prima versiune publică a Calora Ai! 🎉

• Analiză AI a meselor prin fotografiere
• Scor de longevitate zilnic
• Rapoarte lunare de progres
• Rețete cu valori nutriționale
• Urmărire hidratare
• Notificări inteligente
• Dark mode nativ
```

---

## 3. Privacy Policy

**[DENIS — OBLIGATORIU]** Apple necesită un URL public pentru politica de confidențialitate.

**Opțiuni simple:**
1. **GitHub Pages**: Creează `privacy-policy.html` în repo-ul tău public și activează GitHub Pages (`https://yourusername.github.io/vita_cal/privacy`)
2. **Notion**: Crează o pagină publică Notion cu politica de confidențialitate
3. **Carrd.co / Super.so**: O pagină gratuită de single-page website

**Template minimalist** (adaptează și publică):

```
Calora Ai — Politica de Confidențialitate
Ultima actualizare: [data]

1. Date colectate
   - Adresă email (autentificare)
   - Date nutriționale și mese fotografiate
   - Date de sănătate (opțional, prin Apple Health): pași, somn, ritm cardiac
   - Fotografii de mese (procesate de AI, nestocate permanent)

2. Cum folosim datele
   - Personalizarea recomandărilor nutriționale
   - Calculul scorului de longevitate
   - Sincronizare între dispozitive

3. Parteneri
   - Supabase (backend, stocare date) — GDPR compliant
   - OpenAI (analiză AI mese) — datele nu sunt folosite pentru training
   - RevenueCat (gestionare abonamente)

4. Drepturile tale
   - Ștergere completă cont: Profil → Setări → Șterge cont
   - Export date: contact denis.bungheza@gmail.com

5. Contact: denis.bungheza@gmail.com
```

---

## 4. Privacy Nutrition Labels (App Store Connect)

Completează secțiunea **"App Privacy"** în App Store Connect exact astfel:

### Date colectate și legate de utilizator (Linked to User)

| Tip date | Legat de utilizator | Urmărire | Scop |
|---|---|---|---|
| **Health & Fitness** | ✅ Da | ❌ Nu | App Functionality |
| **Email Address** | ✅ Da | ❌ Nu | App Functionality |
| **User ID** | ✅ Da | ❌ Nu | App Functionality |
| **Name** | ✅ Da | ❌ Nu | App Functionality |
| **Photos or Videos** | ✅ Da | ❌ Nu | App Functionality |
| **Other User Content** (mesaje, rețete) | ✅ Da | ❌ Nu | App Functionality |

### Date necolectate
- Locație: ❌ Nu
- Contacte: ❌ Nu
- Navigare web: ❌ Nu
- Informații financiare: ❌ Nu (RevenueCat gestionează, nu colectăm noi)
- Identificatori de dispozitiv: ❌ Nu
- Date de utilizare (diagnostics): ❌ Nu

### Urmărire
- **Does this app use data for tracking?** → **No**
- **NSPrivacyTracking** = `false` (confirmat în PrivacyInfo.xcprivacy)

---

## 5. Required Reason APIs (PrivacyInfo.xcprivacy)

Confirmat în `ios/Runner/PrivacyInfo.xcprivacy`:

| API | Reason Code | Justificare |
|---|---|---|
| `NSPrivacyAccessedAPICategoryUserDefaults` | CA92.1 | `SharedPreferences` pentru setări locale |
| `NSPrivacyAccessedAPICategoryFileTimestamp` | C617.1 | Gestionare fișiere cache/assets |
| `NSPrivacyAccessedAPICategoryDiskSpace` | E174.1 | Verificare spațiu înainte de stocare |
| `NSPrivacyAccessedAPICategorySystemBootTime` | 35F9.1 | `connectivity_plus` + `sqflite` |

---

## 6. In-App Purchases & Subscriptions

### Subscription Setup în App Store Connect

**[DENIS]** Verifică că în App Store Connect > Subscriptions ai configurat:

| Camp | Valoare |
|---|---|
| **Reference Name** | Calora Ai Pro Monthly |
| **Product ID** | *(trebuie să coincidă cu RevenueCat dashboard)* |
| **Subscription Group Name** | Calora Ai Pro |
| **Duration** | 1 Month |
| **Free Trial** | 7 days *(dacă oferi)* |

**Disclosure obligatorie** (deja implementată în `paywallMonthlyDisclaimer` l10n key):
> "Abonamentul se reînnoiește automat cu {price}/lună dacă nu dezactivezi auto-reînnoirea cu cel puțin 24 h înainte de expirare. Gestionează în Setări → ID Apple → Abonamente."

**Localizare pentru App Review**: adaugă prețul în metadata abonamentului pentru toate piețele active.

---

## 7. Export Compliance

| Întrebare | Răspuns |
|---|---|
| Does your app use encryption? | **Yes** — standard HTTPS/TLS (iOS built-in) |
| Is encryption beyond standard? | **No** |
| Exempt from EAR? | **Yes** (standard encryption, Supabase/RevenueCat use industry-standard TLS) |

→ În App Store Connect: **"Yes"** → **"Standard encryption algorithms"** → **Exempt**

---

## 8. Content Rating (Clasificare Conținut)

**Răspunsuri pentru chestionarul App Store:**

| Categorie | Nivel |
|---|---|
| Cartoon or Fantasy Violence | None |
| Realistic Violence | None |
| Sexual Content / Nudity | None |
| Mature/Suggestive Themes | None |
| Horror/Fear Themes | None |
| Medical/Treatment Information | **Infrequent/Mild** *(nutriție, calorii)* |
| Alcohol, Tobacco, Drugs | None |
| Simulated Gambling | None |
| Profanity | None |
| User Generated Content | **Yes** *(mesaje, rețete publice)* — cu moderare |

**Rating recomandat: 4+**

*(Notează: UGC necesită reporting mechanism — asigură-te că există opțiunea de a raporta conținut inadecvat în social features)*

---

## 9. App Review Information

### Demo Account (Obligatoriu pentru autentificare)

**[DENIS]** Creează un cont de test dedicat înainte de submit:

```
Email:    review@calora-ai.app   (sau orice email valid)
Parolă:   CalorAi2026!
```

**Note pentru reviewer** (se completează în App Store Connect → App Review Information):
```
Calora Ai este un tracker de calorii cu AI pentru piața românească.

CONT DE TEST:
Email: [email-ul creat]
Parolă: [parola setată]

FUNCȚIONALITĂȚI PRINCIPALE:
1. Autentifică-te cu emailul de test
2. Fotografiază orice aliment cu camera (sau folosește imaginea din galerie)
3. AI-ul analizează și returnează valorile nutriționale
4. Verifică scorul de longevitate în tab-ul Wellness
5. Explorează rețete în tab-ul Rețete

ABONAMENT (Pro):
- Aplicația funcționează complet fără abonament pentru funcțiile de bază
- Abonamentul Pro deblochează rapoarte avansate și funcții premium
- Contul de test are acces Pro activat pentru review

NOTIFICĂRI:
- Aplicația cere permisiunea pentru notificări în onboarding (opțional, poate fi skip-uit)

CONEXIUNE LA INTERNET:
- Necesară pentru analiza AI a meselor și sincronizarea datelor
```

### Contact Information
```
First Name: Denis
Last Name: Bungheza  
Email: denis.bungheza@gmail.com
Phone: [numărul tău de telefon]
```

---

## 10. Age Rating & Other Settings

| Setare | Valoare |
|---|---|
| **Age Rating** | 4+ |
| **Available in all territories** | Da *(sau restricționează la RO dacă preferi launch local-first)* |
| **Pricing** | Free (with In-App Purchase) |
| **Phased Release** | Recomandare: activează (10% → 20% → 50% → 100% în 7 zile) |

---

## 11. Sign in with Apple

**Status**: ✅ Implementat  
Verifică că în App Store Connect → App Capabilities ai activat **Sign in with Apple**.  
Verifică că în Xcode → Signing & Capabilities ai adăugat **Sign In with Apple** capability.

---

## 12. Pre-Submission Checklist Denis

Bifează fiecare înainte de a apăsa "Submit for Review":

### Obligatoriu
- [ ] **Rulează Migration SQL**: execută `supabase/migrations/20260426_fix_delete_user_auth.sql` în Supabase SQL Editor (șterge auth.users la ștergerea contului — cerință Apple)
- [ ] **Publică Privacy Policy URL** și adaug-o în App Store Connect
- [ ] **Creează cont demo** pentru App Review (`review@calora-ai.app`)
- [ ] **Activează cont demo cu Pro** (activează manual din Supabase sau RevenueCat dashboard)
- [ ] **Verifică RevenueCat Product IDs** sunt identice între App Store Connect și RevenueCat dashboard
- [ ] **Verifică Subscription Group** creat și configurat în App Store Connect
- [ ] **Adaugă Sign in with Apple capability** în Xcode dacă nu e deja

### Build
- [ ] **`flutter build ios --release`** fără erori
- [ ] **Archivează** în Xcode (Product → Archive)
- [ ] **Validează** în Xcode Organizer (Distribute App → Validate App)
- [ ] **Uploadează** în App Store Connect (Distribute App → App Store Connect)

### App Store Connect
- [ ] Completează toate câmpurile de metadata (titlu, descriere, keywords)
- [ ] Uploadează **screenshots** (6.7" + 6.5" + 5.5" obligatoriu, sau iPad dacă îl suporți)
- [ ] Adaugă **Privacy Policy URL**
- [ ] Completează **Privacy Nutrition Labels** (secțiunea 4 de mai sus)
- [ ] Completează **Export Compliance** (secțiunea 7 de mai sus)
- [ ] Completează **Content Rating questionnaire** (secțiunea 8)
- [ ] Adaugă **Demo Account** în App Review Information
- [ ] Verifică **In-App Purchases** sunt aprobate (pot dura 24-48h)

---

## 13. Screenshots

**Dimensiuni necesare** (minim obligatoriu pentru iPhone):

| Device | Dimensiune | Necesar |
|---|---|---|
| iPhone 6.7" (Pro Max) | 1290 × 2796 px | ✅ Obligatoriu |
| iPhone 6.5" (Plus/Max) | 1242 × 2688 px | ✅ Obligatoriu |
| iPhone 5.5" | 1242 × 2208 px | ✅ Obligatoriu |
| iPad Pro 12.9" (6th gen) | 2048 × 2732 px | Doar dacă suporți iPad |

**[DENIS]** Rulează app-ul pe simulator iOS 17+ și fă screenshots în:
1. Home screen (cu mese logate, streak activ)
2. Analiza AI a unei mese (rezultat cu calorii/macros)
3. Tab Wellness (scor longevitate)
4. Tab Rețete (grid cu rețete)
5. Profil (cu avatar, statistici)

Optionally: Add `fastlane snapshot` pentru automatizare.

---

## 14. App Store URL (după aprobare)
```
https://apps.apple.com/ro/app/calora-ai/id[APP_ID]
```
*(completează APP_ID după ce primești confirmarea)*

---

*Document generat: 2026-04-25*  
*Build: 1.0.0+19*  
*Preparat pentru: App Store Connect — Build 19*
