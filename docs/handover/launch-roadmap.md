# OneUP: production launch roadmap, framework and budget (v4: paid consults, owner is the developer)

Purpose: take OneUP from the current demo-mode build (0.3.0+28) to live listings on Google Play and the Apple App Store, India only, at the lowest sensible cost, **with paid per-session consultations with therapists, psychologists and doctors**.

**How to read the numbers.** Prices, fees, taxes, regulations and store rules are from general knowledge, not live quotes or legal advice, and have **not** been checked against current official pages. Items marked `[VERIFY]` must be confirmed (lawyer, chartered accountant, vendor pages) before money is committed. Rupee figures are planning estimates (about ₹85–90 per US$), not quotes.

---

## 1. Product decisions this plan is built on

| # | Decision | What it means |
|---|---|---|
| 1 | **App is free to download and use** | No subscriptions or in-app purchases for app features. Plus is dropped; its features are made free or hidden. |
| 2 | **Real consultants at launch, paid per session** | Users pay a per-session fee when booking a therapist, psychologist or doctor. This is the only payment in v1. Full framework in section 4. |
| 3 | **Market is "coming soon" in v1** | No cart, checkout or orders. No product, tax or medicine-licensing work in v1. |
| 4 | **Admin and consultant portal** | One separate web portal with two roles (admin, consultant). Section 5. |
| 5 | **India only** | English at launch. Stores set to India. INR only. India rules apply (DPDP Act, GST, telemedicine, SMS registration). |
| 6 | **Publisher: Stellar Agents** | See "Must confirm". |
| 7 | **Doctors and psychiatrists are listed at launch** (confirmed) | Gated on the lawyer's telemedicine sign-off and verified registrations; if that slips, the launch plan in section 9 (doctors in v1.1) is the fallback. |
| 8 | **App collects payment and pays consultants out** (confirmed) | Gateway marketplace payouts, platform commission, tax set-up (section 4). |
| 9 | **You are the developer** (confirmed) | No developer or contractor cost in the budget. The timeline is one person's schedule. |

**Must confirm: legal publisher name.** Apple and Google company accounts, the payment gateway account, GST and the privacy policy must all use the same **registered legal entity** name. The project brief names *StellarOne Healthcare Pvt Ltd*; "Stellar Agents" appears on the splash screen. If "Stellar Agents" is only a brand, open the accounts under the registered company and show "Stellar Agents" as the brand. For a healthcare-adjacent app, Apple generally expects the account holder to be the legal entity providing the service `[VERIFY]`.

**Why this plan is bigger than v2:** v2 assumed no payments. Paid consults add a payment marketplace (collection, payouts, refunds, tax), real video sessions, consultant onboarding and verification, a consultant-side tool, and healthcare regulation. These are the largest items in the budget and timeline.

---

## 2. What exists in the app today for Consult

| Piece | State in the repo |
|---|---|
| Consultant types | Psychologist, therapist, nutritionist, wellness coach. **No doctor or psychiatrist type.** |
| Consultant data | Name, bio, languages, dimensions, modes. **No fee, registration number, council, verification status, payout account.** All 8 are SAMPLE. |
| Booking | Slots and bookings tables plus RPCs `book_sample_session` / `cancel_my_booking` (sample data, no payment link). Modes: video, audio, chat. |
| Payment | `payment_screen.dart` is a demo. No payment SDK in `pubspec.yaml`. |
| Session | `call_screen.dart` is a demo UI. No video provider. |
| Consultant side | **None.** No way for a consultant to set availability, see bookings or confirm sessions. |
| Notes | Session notes are kept on device only (good for privacy). |

---

## 3. Framework: eight workstreams

| # | Workstream | Output |
|---|---|---|
| A | **Business, legal and tax** | Company accounts; privacy policy; terms; marketplace terms; consultant agreement; refund policy; DPDP notice; tax set-up (section 4.6) |
| B | **Clinical and content** | Qualified reviewer signs off questions, lessons, crisis flow, companion rules; consultant credentials verified |
| C | **Backend** | Live Supabase; phone OTP + Google + Sign in with Apple; RLS reviewed; backups; payment and video Edge Functions; audit log |
| D | **App changes** | Free-mode conversion; Market coming-soon; real booking, payment and video session flow; hardening; crash reporting; iOS privacy manifest |
| E | **Consult marketplace** | Section 4: onboarding, pricing, payments, payouts, refunds, sessions |
| F | **Admin and consultant portal** | Section 5 |
| G | **QA, security and beta** | Test plan including payments, refunds, video; limited security review; TestFlight and Play closed test |
| H | **Store operations** | Listings, India-only availability, health declarations, submission, staged rollout |

---

## 4. Consult marketplace framework (paid sessions)

### 4.1 Who can be listed
| Provider | Verification required | Notes |
|---|---|---|
| **Psychologists / therapists / counsellors** | Government ID, qualification, professional registration (for clinical psychologists, the Rehabilitation Council of India register) `[VERIFY]`, PAN, bank account | Wellness and counselling scope. Crisis protocol mandatory. |
| **Doctors (including psychiatrists)** | Registration with the National Medical Commission / a State Medical Council, qualification, ID, PAN, bank account `[VERIFY]` | **Telemedicine Practice Guidelines 2020** apply to registered medical practitioners `[VERIFY]`: patient consent, identity, record keeping, limits on what can be prescribed over telemedicine, display of registration number. |
| Nutritionists, wellness coaches | ID, qualification or certification, PAN, bank | Lowest regulatory load; clearly labelled "not medical advice". |

**Decision (confirmed): doctors are included at launch.** The condition below still applies: go live with doctors **only** if your lawyer confirms the platform's obligations under telemedicine rules. The app itself must not diagnose, prescribe or sell medicines (existing project rule). A doctor may give advice and prescribe under their own licence and the guidelines, outside the app's own content. If the lawyer finds the load too heavy, launch with psychologists, therapists, nutritionists and coaches, and add doctors in v1.1. This single call moves about ₹1–2 L and 3–4 weeks.

### 4.2 Consultant onboarding (all through the portal)
Apply → upload documents → admin verifies against the public register and ID → consultant signs the agreement → completes payout KYC with the payment gateway → sets fee, languages, modes, weekly availability → admin approves → profile goes live with a **Verified** badge and registration number shown.

### 4.3 Pricing and commission
- Each consultant sets a per-session fee within a band you define (for example by type and duration).
- The platform keeps a **commission** (for example 15–25%; your business decision).
- Payment gateway fee is typically a percentage of each transaction `[VERIFY]` plus tax; decide whether the platform or the consultant bears it.
- Illustration only: a ₹800 session, 20% commission = ₹160 to the platform; about ₹640 to the consultant before gateway fee, tax deductions and video cost.

### 4.4 Booking and payment flow
1. User picks consultant, mode (video, audio, chat), slot.
2. Server **holds the slot** for about 10 minutes.
3. User pays through the gateway checkout (UPI, cards, netbanking) `[VERIFY]`.
4. The gateway's **webhook** (signature verified, idempotent) confirms payment; only then does the booking become *confirmed*. The app never trusts the client for payment status.
5. Both sides get a receipt and reminders; the consultant sees it in the portal.
6. Session happens; it is marked *completed* (consultant confirmation or automatic after the end time).
7. Payout to the consultant after a hold period (for example 2–7 days) `[VERIFY]`, via the gateway's marketplace or split-settlement product `[VERIFY]` (for example Razorpay Route, or equivalents).

**Booking states:** `pending_payment → confirmed → completed`, plus `cancelled_by_user`, `cancelled_by_consultant`, `no_show_user`, `no_show_consultant`, `refunded`, `disputed`.

### 4.5 Cancellation, refunds, disputes
Suggested starting policy (confirm with lawyer): user cancels 24 hours or more before = full refund; less than 24 hours = partial or none; consultant cancels or does not show up = full refund and a warning; technical failure of the platform's video = rebook or refund. All refunds go back through the gateway. Disputes are handled by an admin with a written outcome stored in the audit log.

### 4.6 Tax and accounting `[VERIFY with a chartered accountant]`
GST on the platform's commission; whether and how GST applies to each provider type's fee; tax deducted at source on payments to sellers on an e-commerce platform; invoices and receipts to users; consultant payout statements; annual filings. Healthcare services have different GST treatment from coaching and nutrition services, so this must be settled before pricing is final.

### 4.7 The live session
- **Video/audio provider:** use a managed SDK (for example Daily, 100ms or similar `[VERIFY]`) with short-lived room tokens created by a server function, **no recording by default**, no session content stored. Typical cost is small per participant-minute `[VERIFY]`.
- **Chat mode:** if offered, define retention and who can read it (default: not stored on the platform beyond delivery, with notice).
- **Cheaper fallback for launch:** a generated external meeting link. It costs nothing but gives weaker privacy and control; not recommended for health conversations.
- **Safety:** an in-session "I need urgent help" button that opens `/crisis`; the consultant agreement includes an escalation protocol; only adults (18+) can book in v1, enforced at sign-up.

### 4.8 Data and privacy
Share only the minimum with the consultant (name, contact for the session, the reason the user typed). Consent screen before the first booking. Session notes the user makes stay on device. Consultants are bound by the agreement and by their own professional confidentiality duties. Delete-my-data must also cover bookings and payment records, subject to legal retention rules for tax records `[VERIFY]`.

### 4.9 Store billing rules `[VERIFY]`
Both stores treat digital goods differently from real-world one-to-one services. Apple's guidelines allow non-In-App-Purchase payment for person-to-person real-time services between two individuals, and Google Play's billing policy has an exception for payments for real-world services `[VERIFY the exact current wording]`. A live video session with a licensed professional is intended to fit this exception, but the app must not sell digital content, premium features or subscriptions through the gateway. Include this reasoning in the store review notes.

### 4.10 Backend design
New or changed tables (all with RLS and an audit log): `consultants` (add registration number, council, fee, status, verified_at, payout account reference), `consultant_applications`, `availability_rules`, `slots`, `bookings` (state machine above), `payments`, `refunds`, `payouts`, `payment_events` (webhook log for idempotency), `consent_records`, `audit_log`.
Edge Functions (server-only secrets): `create-order`, `payment-webhook`, `refund`, `create-video-token`, `reminders`, `payout-report`. The service-role key and gateway secrets never reach the app.

---

## 5. Admin and consultant portal

Because consultants now need to manage their own availability and sessions, the portal serves two roles. It is a **separate web deployment** (for example `portal.<domain>`), not part of the consumer app.

| Role | Can do |
|---|---|
| **Consultant** | Complete onboarding; set fee and weekly availability; see upcoming sessions; join session link; mark complete; view earnings and payout status; see only their own data |
| **Admin** | Verify and approve consultants; suspend a listing; see all bookings, payments, refunds, disputes; issue refunds; publish or hide articles and lessons; view crisis-flag **counts** only (never message text); handle support and deletion requests |

Sign-in uses Supabase auth with roles stored in a server-controlled field and enforced in RLS; every admin action is written to the audit table; admins are a short named list; two-factor sign-in is required for admins `[VERIFY availability]`. Supabase Studio remains the back-up tool for content.

---

## 6. Timeline: planning figure 24–28 weeks full-time (my estimate, not measured)

You are the only developer, so build phases run one after another instead of in parallel. This figure assumes you work on OneUP full time with AI assistance; at about 20 hours a week, expect roughly double. Outside-party tracks (accounts, gateway approval, legal, clinical, consultant recruiting) run in parallel with your coding and fit inside this window. The **critical path** that must start in week 0 is: company documents → D-U-N-S → Apple and Google organization accounts, and company documents → payment gateway business verification and marketplace-payout activation `[VERIFY: can take weeks]`, plus legal documents and SMS registration.

| Phase | Weeks | Work | Exit gate |
|---|---|---|---|
| **0. Accounts and decisions** | 0–3 | Confirm legal entity; start D-U-N-S; enrol Apple and Google as organization; apply for the payment gateway with marketplace payouts; create Supabase Pro; buy domain; start SMS DLT registration `[VERIFY]`; engage lawyer, chartered accountant and clinical reviewer; start recruiting consultants | Store accounts approved; gateway application submitted; consultant shortlist |
| **1. Backend and auth** | 2–7 | Migrations applied; RLS reviewed; phone OTP, Google, Sign in with Apple `[VERIFY]`; deep link tested on devices; backups; staging and production | Sign up, assess, sync, delete my data, sign back in, on both platforms |
| **2. Free-mode conversion** | 7–10 | Plus features made free or hidden; demo checkout removed; all SAMPLE content replaced or removed. **Already done:** Market coming-soon, release build fails without a keystore, iOS privacy manifest, optional crash reporting (off until a DSN is set) | No demo payment or SAMPLE content reachable in a release build |
| **3. Consult marketplace backend** | 10–16 | Tables, booking state machine, payment order and webhook functions, refunds, payouts, video token function, audit log; sandbox payments | Test purchase, refund and payout work end to end in sandbox |
| **4. Consult app and portal** | 16–22 | Real booking and payment screens, receipts, real video session screen, my-sessions states; consultant and admin portal; consultant onboarding flow | A real test consultant is onboarded, booked, paid, sessioned, paid out |
| **5. Content, clinical, legal, tax** | 1–22 | Clinical review; consultant verification and agreements; marketplace terms; refund policy; tax set-up; privacy and consent (outside parties, in parallel) | Written sign-off from clinical reviewer, lawyer and CA |
| **6. Hardening and security** | 22–25 | Accessibility; low-end Android check; limited security review of auth, RLS, payments, webhooks | Clean release builds; no open high security findings |
| **7. QA and beta** | 24–27 | Regression; payments sandbox, then a small live-money pilot with a few real consultants and friendly users; TestFlight and Play closed test (start by week 22 so any required minimum test period finishes in time `[VERIFY]`) | No open critical or high bugs; at least one full real-money session settled and reconciled |
| **8. Submission and launch** | 26–28 | Listings, privacy and Data-safety answers, health declarations `[VERIFY]`, reviewer notes with a demo account and the licensing and payment explanation; **India only**; staged rollout | Both apps live in India |

**Ways to finish sooner:** ship v1.0 without doctors (section 9), which removes about 3–4 weeks of review risk; keep the AI companion switched off; pilot with only 3–5 consultants. Expect one or two review rounds per store; apps connecting users to healthcare professionals draw closer review.

---

## 7. Store checklist (both stores, India only)

- Organization accounts under the registered legal name; territory set to **India** only.
- Public privacy policy, terms and support URLs; in-app **and** web account deletion; crisis help always free and reachable; no diagnosis or treatment claims by the app itself; consistent disclaimer.
- Review notes explaining: consultants are verified, licensed professionals; payments are for real-world one-to-one services; no digital goods are sold through the gateway; how a reviewer can see the booking flow (demo account and test mode).
- **Google:** upload key plus Play App Signing; AAB; Data safety form; Health apps declaration; content rating; current target SDK; closed-test requirement `[VERIFY]`.
- **Apple:** App Store Connect record; privacy labels; `PrivacyInfo.xcprivacy`; Sign in with Apple if Google sign-in stays; TestFlight build; age rating; export-compliance answer.

---

## 8. Budget: minimum viable paid-consult launch (India only, you build it)

All INR, **planning estimates** `[VERIFY with quotes]`. **No developer or contractor cost is included**; your own time is not priced here.

### One-time and project costs (cash)

| Item | Estimate | Assumption |
|---|---|---|
| QA and device testing | ₹0.4 L | A small paid tester pool for payment, refund and video testing; you do the rest |
| Store graphics, screenshots, listing text | ₹0.3 L | Mostly in-house |
| Legal (marketplace terms, consultant agreement, refund policy, privacy, DPDP, telemedicine review) | ₹1.2 L | |
| Chartered accountant (GST, TDS, invoicing set-up) | ₹0.3 L | |
| Clinical content review | ₹0.8 L | One qualified psychologist reviewer |
| Limited security review (auth, RLS, payments) | ₹0.75 L | Strongly recommended before real money moves |
| Insurance (cyber or professional indemnity) | ₹0.3 L | Optional; `[VERIFY]` need and price |
| Launch marketing and consultant acquisition | ₹0.5 L | Organic, referral, local outreach |
| Contingency (about 15%) | ₹0.7 L | |
| **Estimated total (one-time cash)** | **about ₹5.2 L** | Realistic range **₹4–6.5 L**; about ₹3.7 L if you skip the optional insurance and the security review (not recommended) |

### Recurring and platform costs (first year)

| Item | Estimate | Note |
|---|---|---|
| Apple Developer Program | about US$99 per year (about ₹8.7 k) | `[VERIFY]` |
| Google Play Console | about US$25 once (about ₹2.1 k) | `[VERIFY]` |
| Supabase Pro (production) | about US$25 per month (about ₹25 k per year) | Plus a staging project on the free tier; `[VERIFY]` |
| Domain, web hosting for portal and policy pages | about ₹3–10 k | Free hosting tiers may be enough `[VERIFY]` |
| SMS OTP (India) | about ₹7 k DLT registration plus about ₹10–20 k early usage | `[VERIFY]` |
| AI companion | about ₹3 k per month capped (about ₹36 k per year) | Hard cap; can be switched off for v1 |
| Video sessions | tens of rupees per session | Per participant-minute pricing `[VERIFY]`; free minute tiers may cover early volume |
| Payment gateway fee | percentage of each payment `[VERIFY]` | Passed through or built into the commission |
| CI builds (Codemagic) | ₹0 to start | `[VERIFY]` |
| Crash reporting and analytics | ₹0 | Free tiers `[VERIFY]` |
| Support and operations | ₹0.3–0.6 L per month once live | Verification of new consultants, refunds, disputes |
| **Estimated first-year fixed running cost** | **about ₹1.5–2.5 L**, plus per-session video and gateway fees | Excludes support salaries |

### Total first-year cash (before any revenue)
| | Estimate |
|---|---|
| **You build it** | **about ₹5.5–9 L** (one-time ₹4–6.5 L plus fixed running ₹1.5–2.5 L); central estimate about ₹7 L |
| Optional: hire a contractor for the consultant portal only | add about ₹0.5–1 L if you want help with that piece |

### Illustrative unit economics (not a forecast)
At an average fee of ₹800, a 20% commission and 300 paid sessions a month: sales about ₹2.4 L per month, commission about ₹48 k, less gateway fees and video cost, so roughly ₹30–35 k per month net before support costs `[VERIFY all inputs]`. At these volumes the platform's own running costs are the break-even driver, so the commission rate and volume matter more than any single fixed cost.

### What I left out to stay minimal
Hired developers; custom analytics; full admin analytics; reviews and ratings; chat recording; group sessions; subscriptions or packs; push-notification server; Hindi and regional languages; paid marketing beyond the launch budget; a dedicated QA hire; an extensive penetration test.

---

## 9. Staged option to lower risk and cost
If cash or time is tight, ship in two steps without changing the framework:
- **v1.0:** app free; paid sessions with **psychologists, therapists, nutritionists and coaches only** (no doctors); Market coming-soon.
- **v1.1 (after about 6–8 weeks):** add doctors and psychiatrists once the lawyer's telemedicine review is complete; add reviews, packs and Hindi.
This removes the heaviest regulatory item from the first store review and keeps the first-year cash toward the lower end of the ranges above.

---

## 10. Top risks (updated)

| Risk | Mitigation |
|---|---|
| Healthcare regulation (telemedicine rules, professional registration) | Verify every registration; lawyer review; no in-app prescribing; doctors in v1.1 if needed |
| Payments and money handling (split payouts, refunds, tax) | Marketplace-capable gateway, webhook-only confirmation, reconciliation report, CA sign-off, small live pilot before launch |
| Store rejection (medical claims, payment rules, demo content) | Review notes explaining the real-world-service exception; remove all SAMPLE and demo content; consistent disclaimer |
| Consultant quality or misconduct | Verification, agreement, suspension tool, audit log, complaint route |
| Crisis handling in or around sessions | Clinical sign-off; urgent-help button; consultant escalation protocol; 18+ only |
| Gateway activation delay | Apply in week 0; sandbox work meanwhile |
| Entity and D-U-N-S delays | Start in week 0; legal name must match everywhere |
| Admin or consultant data access abuse | Server-enforced roles, audit log, least-privilege RLS, no message text exposed |
| Debug-signed or leaked-secret build | Release fails without a keystore; secrets only in CI and server variables |
| AI companion cost or unsafe replies | Server-side key, rate limit, spend cap, rules in `spec.json`; or off for v1 |

## 11. First 14 days
1. Confirm the legal entity and start D-U-N-S, Apple and Google enrolment.
2. Apply for a payment gateway account with marketplace payouts `[VERIFY product name and eligibility]`.
3. Create the Supabase Pro project and buy the domain; start SMS DLT registration.
4. Engage the lawyer, the chartered accountant and the clinical reviewer; decide commission and refund policy.
5. Shortlist 5–10 real consultants (mix of psychologists/therapists, plus doctors if included at launch) and start collecting their documents and consent.
6. Safe code work is done (release keystore guard, Market coming-soon, iOS privacy manifest, optional crash reporting). Next code step: free-mode conversion of Plus, then the consult data model.
