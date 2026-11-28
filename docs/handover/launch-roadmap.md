# OneUP: production launch roadmap, framework and budget (v2, minimal budget)

Purpose: take OneUP from the current demo-mode build (0.3.0+28) to live listings on Google Play and the Apple App Store, India only, at the lowest sensible cost.

**How to read the numbers.** Prices, fees and store rules are from general knowledge, not live quotes, and have **not** been checked against current vendor pages. Items marked `[VERIFY]` must be confirmed before money is committed. Rupee figures are planning estimates (about ₹85–90 per US$), not quotes from any vendor or agency.

---

## 1. Product decisions this plan is built on

| # | Decision | What it means |
|---|---|---|
| 1 | **Free app at launch** | No subscriptions, no in-app purchases, no payment gateway. Plus is dropped: its features are either made free or hidden. Removes the biggest cost and the biggest store-policy risk. |
| 2 | **Real consultants at launch** | Real, verified professionals replace the SAMPLE ones. See the assumption below on how booking works with no payments. |
| 3 | **Market is "coming soon" in v1** | No cart, checkout or orders at launch. Market tab shows a coming-soon page (optionally a wishlist or notify-me sign-up). No product, tax or medicine-licensing work in v1. |
| 4 | **Admin: lightweight** (my decision, section 4) | Supabase dashboard for content plus one small web admin for consult requests and consultants. |
| 5 | **India only** | English UI at launch; Hindi/regional languages later. Stores set to India only. India rules apply (DPDP Act, SMS DLT registration). |
| 6 | **Publisher: Stellar Agents** | See "Must confirm" below. |

**Assumption on decision 2 (please confirm):** with no payments in v1, consult booking works as a **request**. The user picks a consultant and a slot, the request goes to the consultant (and admin), and the consultant confirms. Any fee is settled directly between user and consultant outside the app. Payments inside the app can come in v1.1. Services delivered outside the app are generally treated differently from digital goods by the stores `[VERIFY]`, and your lawyer should check this model, plus consultant credentials and any telehealth rules `[VERIFY]`, before launch.

**Must confirm: legal publisher name.** Apple and Google company accounts require a **registered legal entity**, and the D-U-N-S record, the store account and the public privacy policy must all use the same legal name. The project brief names *StellarOne Healthcare Pvt Ltd*; "Stellar Agents" appears on the splash screen. If "Stellar Agents" is only a brand, the accounts must still be opened under the registered company name, and "Stellar Agents" can be the displayed brand. If it is a separate registered entity, tell me and the plan stays the same.

---

## 2. What the decisions remove from the earlier plan

- Plus billing, Apple In-App Purchase and Google Play Billing, and store commission: gone.
- Payment gateway (Razorpay or similar) and refund handling: gone for v1.
- Market commerce (cart, checkout, orders, medicine rules): gone for v1.
- Estimated saving: about 4–6 weeks and ₹1–2 L of development, and most of the store-review risk about "demo" and payment screens.

## 3. Framework: seven workstreams

| # | Workstream | Output |
|---|---|---|
| A | **Business and legal** | Company developer accounts, privacy policy, terms, DPDP notice and consent text, consultant agreement, grievance officer |
| B | **Clinical and content** | A qualified reviewer signs off assessment questions, lessons, crisis flow and companion rules; consultant credentials verified |
| C | **Backend** | Live Supabase project, phone OTP + Google + Sign in with Apple, RLS reviewed, backups, `companion` function with a spend cap |
| D | **App changes for v1** | Free-mode conversion, Market coming-soon, consult request flow, hardening, crash reporting, iOS privacy manifest |
| E | **Admin** | Supabase dashboard + small admin web page (section 4) |
| F | **QA and beta** | Test plan, device matrix, TestFlight and Play closed test |
| G | **Store operations** | Listings, India-only availability, privacy answers, submission, staged rollout |

## 4. Admin decision (my recommendation)

**What the app's workflow needs an admin to do:** confirm or decline consult requests; add and edit consultants and their availability; publish or hide articles; see counts of crisis-flag events (counts only, never message text); handle support and deletion requests.

**Decision: two tiers, built only as far as v1 needs.**
1. **Supabase Studio (free, no code)** for articles, lessons data, products catalogue and support lookups, locked down with RLS and a small number of named admins.
2. **One small web admin page**, a separate deployment (for example `admin.<domain>`), not part of the consumer app, for consult requests and consultants. Sign-in with Supabase auth, with an `admin` role stored in a server-controlled field and enforced in RLS, so a normal user can never reach it. Every change is written to an audit table.

**Why not a full admin:** roles, analytics dashboards and content editors cost ₹2 L or more and aren't needed for a free, India-only v1. They can follow when volume justifies it.

**Why separate from the app:** an admin screen inside the consumer app ships its code to every user's phone and widens the attack surface on health-adjacent data.

---

## 5. Timeline: about 14 weeks (12 best case, 16 if accounts or legal slip)

Tracks run in parallel. The critical path is **company accounts, legal documents and SMS registration**, because those depend on outside parties.

| Phase | Weeks | Work | Exit gate |
|---|---|---|---|
| **0. Accounts and decisions** | 0–2 | Confirm legal entity; start **D-U-N-S** (free, can take days to weeks `[VERIFY]`); enrol Apple Developer Program and Google Play Console as an organization; create Supabase Pro project; buy domain; start **SMS DLT registration** for OTP `[VERIFY]`; engage lawyer and clinical reviewer | Both store accounts approved; Supabase live |
| **1. Backend and auth** | 1–6 | Apply migrations; RLS review with Supabase advisors; phone OTP, Google, **Sign in with Apple** `[VERIFY]`; redirect URL and Android deep link tested on real devices; backups; staging and production; `companion` function with rate limit and cost cap | Sign up, assess, sync, delete my data, and sign back in, on both platforms |
| **2. Free-mode conversion** | 3–8 | Make Plus features free or hide them; remove demo checkout and "demo" labels; Market becomes coming-soon; consult request flow replaces demo payment; remove or replace every SAMPLE item | No demo payment or SAMPLE content reachable in a release build |
| **3. Content, clinical, legal** | 1–10 | Clinical review of all questions, bands, crisis keywords, `/crisis` resources and 50 lessons; resolve every `[VERIFY]`; onboard and verify real consultants (credentials, written consent to be listed, agreement); privacy policy, terms, DPDP consent, grievance officer; public support page | Written sign-off from clinical reviewer and lawyer |
| **4. Admin v1** | 5–9 | Admin role and RLS, consult-request and consultant pages, audit log, deployed behind sign-in | Admin can confirm a real request end to end |
| **5. Hardening** | 6–10 | Release build must **fail** without a real keystore; Play App Signing; crash reporting; iOS `PrivacyInfo.xcprivacy`; set real `APP_STORE_APPLE_ID`; accessibility and low-end Android check; web account-deletion page | Clean release builds for both stores |
| **6. QA and beta** | 8–12 | Regression pass; device matrix (about 6 Android, 4 iPhone); TestFlight and **Google Play closed test**. Start the closed test by week 8 because it may need to run for a minimum number of days before production `[VERIFY]` | No open critical or high bugs |
| **7. Submission and launch** | 11–14 | Listings, screenshots, privacy and Data-safety answers, Health apps declaration `[VERIFY]`, age rating, reviewer demo account and notes; **India only** availability; staged rollout | Both apps live in India |

Expect one or two review rounds per store; health-adjacent apps often get questions about medical claims.

---

## 6. Store checklist (both stores, India only)

- Organization accounts under the registered legal name; territory set to **India** only.
- Public privacy policy, terms and support URLs; in-app **and** web account deletion; crisis help always free and reachable; the disclaimer *"OneUp is for wellness awareness, not medical diagnosis"* kept consistent; no diagnosis or treatment claims.
- **Google:** upload key plus Play App Signing; AAB; Data safety form; Health apps declaration; content rating; current target SDK `[VERIFY]`; closed-test requirement met.
- **Apple:** App Store Connect record; privacy labels; `PrivacyInfo.xcprivacy`; Sign in with Apple if Google sign-in stays; TestFlight build; age rating; export-compliance answer.
- No payment, subscription or purchase screens in the build at all.

---

## 7. Budget: minimum viable launch (India only, free app)

All INR, **planning estimates** built on stated assumptions `[VERIFY with quotes]`.

### One-time and project costs

| Item | Estimate | Assumption |
|---|---|---|
| Flutter developer: backend integration, free-mode conversion, consult requests, hardening, store submission | ₹2.4 L | 1 developer for 3 months (about ₹80 k per month) |
| Admin v1 (small web page, roles, audit log) | ₹0.5 L | Built by the same developer, about 1–2 weeks |
| QA | ₹0.3 L | Internal team plus a small paid device or tester pool |
| Store graphics, screenshots, listing text | ₹0.3 L | Mostly in-house with free design tools |
| Legal | ₹0.6 L | Privacy policy, terms, DPDP consent, consultant agreement, one review |
| Clinical content review | ₹0.8 L | One qualified psychologist reviewer, honorarium; consultants themselves are onboarded separately |
| Security test | ₹0 | Skipped in the minimum plan; use Supabase advisors and an internal RLS checklist |
| Launch marketing | ₹0.3 L | Organic launch, referral, local outreach |
| Contingency (about 15%) | ₹0.7 L | |
| **Estimated total (one-time)** | **about ₹5.9 L** | Realistic range **₹4.5–6.5 L** |

If your own team writes the code and content, the cash cost falls to roughly **₹2.5–3 L** (legal, clinical review, accounts, SMS registration, marketing, contingency).

### Platform and running costs (first year)

| Item | Estimate | Note |
|---|---|---|
| Apple Developer Program | about US$99 per year (about ₹8.7 k) | `[VERIFY]` |
| Google Play Console | about US$25 once (about ₹2.1 k) | `[VERIFY]` |
| Supabase Pro (production) | about US$25 per month (about ₹25 k per year) | The free tier pauses after inactivity and has no backups; not suitable for health-adjacent data. `[VERIFY]` |
| Domain and web hosting | about ₹1–3 k | Static hosting for the admin page and policy pages on a free tier `[VERIFY]` |
| SMS OTP | about ₹7 k DLT registration plus about ₹10 k for early usage | India DLT rules, per-SMS price varies `[VERIFY]` |
| AI companion | about ₹3 k per month capped (about ₹36 k per year) | Hard monthly cap on the server. Can be switched off in v1 to save this. |
| CI builds (Codemagic) | ₹0 to start | Free tier may cover launch builds `[VERIFY]` |
| Crash reporting and analytics | ₹0 | Free tiers `[VERIFY]` |
| Payment gateway and store commission | **₹0** | No payments in v1 |
| **Estimated first-year running cost** | **about ₹0.9–1.2 L** | About ₹0.5 L if the AI companion is off |

### Total first-year cash

| | Estimate |
|---|---|
| Minimum viable launch (hire one developer) | **about ₹5.4–7.7 L** (one-time ₹4.5–6.5 L plus first-year running ₹0.9–1.2 L) |
| Own team builds the code | **about ₹3.4–4.2 L** (one-time ₹2.5–3 L plus running ₹0.9–1.2 L) |

For comparison, the earlier plan's "Lean" one-time estimate was about ₹5.6 L. This plan costs about the same but delivers more (real consultants and an admin), because payments and Market commerce are out of v1.

### What I deliberately left out to stay minimal
Custom full admin; independent penetration test; paid analytics; payment gateway; Hindi and regional languages; push-notification server (local reminders already work); dedicated QA hire; paid marketing.

---

## 8. Top risks (updated)

| Risk | Mitigation |
|---|---|
| Real consultants and clinical liability | Verify credentials, written agreement, clear scope ("wellness, not treatment"), crisis path first, lawyer review |
| Store rejection for medical claims or missing declarations | Consistent disclaimer; complete health declarations; clear reviewer notes |
| Leftover demo or SAMPLE content | A release-build test that fails if any SAMPLE or demo string is reachable |
| Entity and D-U-N-S delays | Start in week 0; the legal name must match everywhere |
| Missing Sign in with Apple | Add it with Google sign-in |
| DPDP and health-data compliance | Consent records, deletion, breach plan, lawyer review |
| Admin access abuse | Server-enforced role, audit log, named admins only, no message text exposed |
| AI companion cost or unsafe replies | Server-side key, rate limit, spend cap, rules in `spec.json`; or switch it off for v1 |
| Debug-signed or leaked-secret build | Release fails without a keystore; secrets only in CI variables |

## 9. First 14 days

1. Confirm the legal entity (section 1) and start D-U-N-S, Apple and Google enrolment.
2. Create the Supabase Pro project (separate or paid org) and buy the domain.
3. Start SMS DLT registration; engage the lawyer and the clinical reviewer.
4. Shortlist the real consultants and start collecting credentials and consent.
5. Start the code changes I can do now: release build fails without keystore, free-mode conversion plan, Market coming-soon screen, iOS privacy manifest, crash reporting.
