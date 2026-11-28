# OneUP: production launch roadmap, framework and budget

Purpose: take OneUP from the current demo-mode build (0.3.0+28) to live listings on Google Play and the Apple App Store.

**How to read the numbers.** Every price, fee and store rule below is from general knowledge, not a live quote, and has **not** been checked against current vendor pages. Items marked `[VERIFY]` must be confirmed before money is committed. Rupee figures are planning estimates built on stated assumptions (about ₹85–90 per US$), not quotes from any vendor or agency. Treat them as a range to negotiate against.

---

## 1. Where the app stands today (from the repo)

| Area | State |
|---|---|
| App features | Assess, results, Focus, Learn (50 lessons), 16 games, Market, Consult, Plus, companion, reports, privacy center. 280 tests pass; analyzer clean. |
| Data / auth | **Demo mode only.** Any 10-digit phone, OTP `123456`, data on device. No live Supabase project. Migrations (10 files) tested on local Postgres only. |
| Payments | **Demo only.** Plus, market checkout and consult payments are fake. No payment SDK in `pubspec.yaml`. |
| Content | Products, consultants, experts, org data, Plus prices are all **SAMPLE**. Assessment questions and lessons not yet reviewed by qualified people. |
| Android | Login-callback intent-filter added (untested on a device). Release build **falls back to debug signing if no keystore exists**: a store-upload risk. |
| iOS | Codemagic to TestFlight pipeline exists; `APP_STORE_APPLE_ID` is still `0000000000`. No `PrivacyInfo.xcprivacy`. |
| Missing for production | Crash reporting, analytics, push, real SMS, Sign in with Apple, public privacy-policy and terms URLs, web account-deletion page, store listings and assets, admin tooling. |

---

## 2. Framework: eight workstreams

| # | Workstream | Output |
|---|---|---|
| A | **Business and legal** | Registered entity details, privacy policy, terms, DPDP notice and consent text, refund and grievance policy, disclaimers reviewed by a lawyer |
| B | **Clinical and content governance** | Qualified reviewers sign off assessment questions, lessons, crisis flow, companion rules; real expert and consultant onboarding |
| C | **Backend** | Live Supabase project, auth (phone OTP + Google + Apple), RLS reviewed, migrations applied, backups, `companion` function, monitoring |
| D | **App hardening** | Remove demo paths from release builds, crash reporting, push, privacy manifest, deep links, performance and accessibility pass |
| E | **Payments and commerce** | Real Plus billing, real consult payments, a decision on Market (see section 6) |
| F | **QA and beta** | Test plan, device matrix, internal then closed then external beta, bug triage |
| G | **Store operations** | Developer accounts, listings, screenshots, data-safety and privacy answers, review submission, release |
| H | **Operations after launch** | Admin tooling, support inbox, monitoring and alerts, release cadence, content updates |

---

## 3. Roadmap (about 16–20 weeks, parallel tracks)

Weeks are elapsed time with a small team. The **critical path** is account and legal setup (A, G), because those depend on outside parties and cannot be rushed with developer effort.

### Phase 0: decisions and accounts (weeks 0–3)
Do these first; several have waiting periods.
- Decide the legal publisher name. Apple and Google both want an **organization** account for a company app: needs a D-U-N-S number (free but can take days to weeks) `[VERIFY]`.
- Enrol in **Apple Developer Program** and **Google Play Console** under StellarOne Healthcare Pvt Ltd.
- Decide scope questions in section 6 (payments, Market, consult model, admin).
- Appoint the clinical reviewer(s) and a lawyer familiar with India's DPDP Act and health apps.
- Create the Supabase org/project (separate account or paid org, because the free tier allows 2 active projects per person).
- Buy the domain; set up support email, privacy-policy and terms pages.

**Exit gate:** both developer accounts approved; Supabase project exists; scope decisions written down.

### Phase 1: backend and auth (weeks 2–7)
- Apply migrations; review RLS on every table; confirm `delete_my_data()` removes all user data including storage objects.
- Phone OTP: choose an SMS provider. In India this typically needs **DLT registration** with the telecom regulator and an approved template `[VERIFY]`. Allow 1–3 weeks.
- Google sign-in (Web client ID, Android SHA-1/SHA-256, iOS client) and **Sign in with Apple**. Apple's rule 4.8 generally requires an equivalent privacy-preserving login option when other third-party logins are offered `[VERIFY]`.
- Register `in.stellarone.oneup://login-callback`; test sign-in on real Android and iOS devices.
- Deploy `companion` Edge Function with server-side AI key; add rate limits and a cost cap.
- Backups, alerts, separate staging and production projects.

**Exit gate:** a new user can sign up, assess, sync, delete their data and come back, on both platforms, against the live backend.

### Phase 2: content, clinical and compliance (weeks 2–12, parallel)
- Clinical review of all 8x9 assessment items, band wording, crisis detection keywords and `/crisis` resources; record the reviewer's name and date.
- Review all 50 lessons; resolve every `[VERIFY]` marker; replace SAMPLE experts, consultants, org data with real ones (with their written consent) or remove those screens at launch.
- Legal documents: privacy policy, terms, consent text, DPDP notice, grievance officer, data-retention policy, and how data is handled for minors (set a minimum age and enforce it).
- Check the **Telemedicine Practice Guidelines** and any licensing rules before offering paid consults `[VERIFY]`.

**Exit gate:** written sign-off from clinical reviewer and lawyer.

### Phase 3: payments and commerce (weeks 6–12)
- **Plus subscription:** digital subscriptions sold inside the apps generally must use Apple In-App Purchase and Google Play Billing, with store commission (often 15–30%) `[VERIFY]`. Use a server-validated entitlement (for example RevenueCat or your own receipt validation) so Plus status lives in Supabase.
- **Consult payments:** paying a human for a real-world session may use a gateway such as Razorpay instead of store billing `[VERIFY]` with each store's current rules.
- **Market:** see section 6. Selling medicines directly is out of scope and must stay consult-first.
- Replace every "demo" label with real behavior or remove the feature.

**Exit gate:** a real test purchase, refund and restore work end to end in sandbox on both stores.

### Phase 4: hardening and release engineering (weeks 8–14)
- Release builds must **fail** without a real keystore (remove the debug-signing fallback); enable Play App Signing.
- Add crash reporting and basic privacy-respecting analytics; add push notifications if the ritual reminder needs server push.
- iOS: add `PrivacyInfo.xcprivacy`, review permission strings, set the real `APP_STORE_APPLE_ID`. Android: confirm the target SDK meets Google's current requirement `[VERIFY]`.
- Performance on low-end Android (minSdk 23), accessibility (screen reader, large text), offline behavior.
- Web account-deletion page and public support page (Google requires a deletion URL for apps with accounts `[VERIFY]`).

### Phase 5: QA and beta (weeks 10–16)
- Full regression: assessment scoring, bands, crisis path, delete-my-data, payments, deep links, every game.
- Device matrix: at least 6 Android (low, mid, high; Android 9–15) and 4 iPhones including a small screen.
- Betas: internal, then **TestFlight** and a **Google Play closed test**. New personal Play accounts have had to run a closed test with a minimum number of testers for a minimum number of days before production `[VERIFY]`; plan 2+ weeks even for an organization account, to be safe.
- Optional but recommended: an independent security test of auth, RLS and the companion function.

**Exit gate:** no open critical or high bugs; crash-free sessions in beta at an agreed target.

### Phase 6: submission and launch (weeks 15–20)
- Store listings, screenshots, short video, privacy answers (Apple privacy labels; Google Data safety and Health apps declaration), age ratings, content declarations `[VERIFY]`.
- Review notes with a working demo account, a plain explanation of the wellness-awareness disclaimer, and the crisis resources.
- Expect review rounds: Apple often 1–3 days per round; health-adjacent apps can get questions about medical claims. Budget 1–2 rejections.
- Staged rollout (for example 10% to 50% to 100%) on Play; phased release on iOS.

### Phase 7: after launch (ongoing)
- Weekly crash and review monitoring, monthly releases, quarterly content reviews, annual store renewals.

---

## 4. Store-readiness checklist

**Both stores:** organization account; public privacy policy and terms URLs; in-app and web account deletion; crisis resources always free and reachable; no medical diagnosis or treatment claims; screenshots without real personal data; support contact; a reviewer demo account.

**Google Play:** upload key + Play App Signing; AAB build; Data safety form; Health apps declaration; content rating; target SDK current; closed-test requirement met; testing track before production.

**Apple:** App Store Connect app record; privacy labels; `PrivacyInfo.xcprivacy`; Sign in with Apple (if other social login stays); in-app purchase products approved; TestFlight build; age rating; export-compliance answer.

---

## 5. Budget

All figures INR, **planning estimates**. Three scenarios so you can choose scope. "Team" costs assume Indian freelance or small-agency rates `[VERIFY with quotes]`.

### One-time and project costs

| Item | Lean | Recommended | Full |
|---|---|---|---|
| Flutter developer(s): finish backend integration, payments, hardening | 1 dev x 4 mo, ₹2.4 L | 1 senior dev x 4 mo, ₹3.5 L | 2 devs x 5 mo, ₹7 L |
| Backend / DevOps (Supabase, RLS review, CI) | included above | ₹1.2 L (part time) | ₹2.5 L |
| QA and device testing | founder + friends, ₹0.2 L | ₹0.8 L | ₹1.5 L (dedicated) |
| UI/UX polish, store graphics, listing video | ₹0.3 L | ₹0.8 L | ₹1.5 L |
| Legal (privacy policy, terms, DPDP, consent, telemedicine check) | ₹0.5 L | ₹1.2 L | ₹2 L |
| Clinical content review (psychologist / reviewers, honoraria) | ₹1 L | ₹2 L | ₹3.5 L |
| Independent security test | skip | ₹1 L | ₹2 L |
| Admin panel (custom, see section 6) | Supabase dashboard only | simple admin, ₹1 L | full admin, ₹2.5 L |
| Launch marketing | ₹0.5 L | ₹2 L | ₹5 L |
| Contingency (about 15%) | ₹0.7 L | ₹2.2 L | ₹4 L |
| **Estimated total (one-time)** | **about ₹5.6 L** | **about ₹16 L** | **about ₹32 L** |

### Recurring and platform costs

| Item | Cost (approx.) | Note |
|---|---|---|
| Apple Developer Program | US$99 per year (about ₹8–9 k) | `[VERIFY]` |
| Google Play Console | US$25 one-time (about ₹2 k) | `[VERIFY]` |
| Supabase Pro (production) | about US$25 per month per project (about ₹25 k/yr) | `[VERIFY]`; add a staging project |
| Domain, email, web hosting | ₹3–10 k per year | Netlify free or paid tier `[VERIFY]` |
| CI builds (Codemagic) | ₹0–8 k per month | pay per build minute `[VERIFY]` |
| SMS OTP (India) | DLT registration one-time plus a per-SMS fee | `[VERIFY]`; scales with sign-ups |
| AI companion (LLM API) | ₹5–30 k per month at early scale | scales with usage; set a hard cap |
| Crash reporting / analytics | free tiers at first | `[VERIFY]` |
| Payment gateway (consults) | about 2% per transaction plus tax | `[VERIFY]`, no fixed fee typical |
| Store commission on Plus | commonly 15–30% of subscription revenue | `[VERIFY]`; small-business programs may reduce it |
| Support and operations | ₹0.3–1 L per month once live | part-time support + monitoring |

**Rough first-year running cost after launch:** about ₹3–6 L (Lean), ₹6–12 L (Recommended), ₹12–25 L (Full), excluding salaries beyond what is listed.

---

## 6. Decisions needed from the product owner

These change scope and budget the most:

1. **Payments:** go live with Plus subscriptions at launch, or launch free and add Plus in a later release? (Launching free removes Phase 3, cuts 4–6 weeks and ₹1–2 L.)
2. **Consult:** real licensed professionals at launch, or "coming soon"? Real consults add legal, onboarding and payment work.
3. **Market:** keep as a curated affiliate or partner catalogue, remove for v1, or run real commerce? Medicines stay consult-first and are never sold directly. Real commerce adds seller, tax and licensing work.
4. **Admin page:** the repo has none (only the demo `/org` team dashboard). Options: manage content through Supabase dashboard for v1 (cheapest); a small web admin for articles, products, consultants and bookings; or a full admin with roles and audit logs. Any admin needs real auth, roles and audit logging before it touches live data.
5. **Regions and languages:** India only, or global? English only, or Hindi and regional languages at launch?
6. **Entity and account owner:** which legal entity and which person owns the developer accounts.

---

## 7. Top risks

| Risk | Mitigation |
|---|---|
| Store rejection for medical claims or missing health declarations | Keep "wellness awareness, not diagnosis" wording consistent; complete health declarations; provide reviewer notes |
| Apple rejection for demo or SAMPLE content, or missing Sign in with Apple | Remove or replace all SAMPLE content; add Sign in with Apple |
| Payments rules (store billing vs gateway) | Confirm with each store's current guidelines before building |
| DPDP / health-data compliance | Lawyer review, consent records, deletion, breach plan |
| Crisis handling failure | Clinical sign-off on keywords and resources; test the crisis path every release |
| Org account and D-U-N-S delays | Start in week 0 |
| Debug-signed or leaked-secret build shipped | Fail the release build without a keystore; secrets only in CI variables |
| AI companion cost or unsafe replies | Server-side key, rate limit, spend cap, content rules in `spec.json` |
| Free-tier Supabase limits and pausing | Use a paid production project |

---

## 8. First 14 days (next actions)

1. Confirm the legal entity and start D-U-N-S, Apple and Google enrolment.
2. Make the six decisions in section 6.
3. Create the Supabase production project in a paid or separate org.
4. Engage the lawyer and the clinical reviewer.
5. Order the domain; publish placeholder privacy, terms and support pages.
6. Choose the SMS provider and start DLT registration.
7. Make the release build fail without a real keystore, and add crash reporting (small, low-risk code changes I can do next).
