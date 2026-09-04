# Vendo — Implementation Order

> **Purpose:** Build sequence for MVP + Should-Have features.  
> **Companion docs:** [FEATURE_BREAKDOWN.md](./FEATURE_BREAKDOWN.md) (user stories & AC) · [UI_SPECS.md](./UI_SPECS.md) (layouts & AI prompts) · [ARCHITECTURE.md](./ARCHITECTURE.md) (code structure)  
> **Stack:** Flutter · Bloc · Kiwi · Dio · GoRouter · Firebase  
> **Progress:** Phases 0–5 complete in code (through Orders 8.1–8.6). Portfolio loop Auth → Browse → Cart → Checkout → Orders is demoable. Next: [Phase 6 — Search, Sort & Basic Filters](#phase-6--search-sort--basic-filters). Device loop for live order status still recommended.

---

## How to Use This Doc

- Follow **phases in order** — later phases depend on earlier ones.
- **Screens** listed per phase are what you build or materially update in that phase.
- **Features** reference IDs from `FEATURE_BREAKDOWN.md` (e.g. `1.2` = Auth sign-in).
- `(modal)` = bottom sheet or dialog, not a full route.
- `(overlay)` = banner/snackbar layered on existing screens.
- `(widget)` = reusable component, not a navigable screen.

---

## Screen Inventory (Full App)

Quick reference — all navigable screens by route:

| Screen | Route | Phase introduced |
|---|---|---|
| Splash | `/` | 1 |
| Login | `/login` | 1 |
| Register | `/register` | 1 |
| Forgot Password | `/forgot-password` | 1 |
| Main Shell (bottom nav) | shell | 0 |
| Home | `/home` | 2 |
| Categories | `/categories` | 2 |
| Product List | `/categories/:categoryId` | 2 |
| Product Detail | `/products/:id` | 2 |
| Cart | `/cart` | 3 |
| Checkout | `/checkout` | 4 |
| Address Form | `/checkout/address` · `/profile/addresses/add` · `/profile/addresses/:id/edit` | 4 |
| Order Confirmation | `/checkout/success/:orderId` | 4 |
| Orders | `/orders` | 5 |
| Order Detail | `/orders/:orderId` | 5 |
| Search | `/search` | 6 |
| Profile | `/profile` | 7 |
| Edit Profile | `/profile/edit` | 7 |
| Addresses | `/profile/addresses` | 4 (minimal) · 7 (full) |
| Wishlist | `/wishlist` | 9 |
| Settings | `/settings` | 10 |

**Modals / overlays (not routes):** Sort sheet, Filter sheet, Sign-out confirm, Checkout error dialog, Offline banner, In-app notification banner, Notification permission explainer.

---

## Phase 0 — Project Scaffold

**Goal:** Runnable app skeleton with architecture in place. No user-facing features yet.

**Estimated effort:** ~8–10h

### Features
- None from breakdown — engineering foundation only.

### Screens & UI

| Item | Type | Notes |
|---|---|---|
| Main Shell | screen | Bottom nav with 5 placeholder tabs (empty body) |
| — | — | No auth, no real content yet |

### Deliverables
- [x] Flutter project (iOS + Android)
- [x] Folder structure (feature-first, clean architecture)
- [x] Kiwi container: Dio, Firebase instances, empty registrations
- [x] GoRouter: shell route + placeholder child routes
- [x] App theme (light mode baseline)
- [x] Firebase project linked (Auth, Firestore, Storage, FCM)
- [x] Core widgets implemented: loading skeleton (16.1), error view (16.2), buttons (16.4), SnackBar pattern (16.3)
- [x] Firestore smoke test (read one seeded product doc)

### Exit criteria
App launches → bottom nav visible → no crashes → Firebase connected.

---

## Phase 1 — Authentication

**Goal:** User can register, sign in, reset password, and stay logged in across restarts.

**Estimated effort:** ~10–12h

### Features
| ID | Feature |
|---|---|
| 1.1 | Email/password sign-up |
| 1.2 | Email/password sign-in |
| 1.3 | Google Sign-In |
| 1.4 | Password reset |
| 1.5 | Session management & auth guard |
| 1.6 | Sign out *(dialog only; full entry points in Phase 7/10)* |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Splash** | `/` | New — checks auth, redirects |
| **Login** | `/login` | New — email sign-in + Google button |
| **Register** | `/register` | New |
| **Forgot Password** | `/forgot-password` | New — includes success state ("Check your inbox") per [UI 1.4](./UI_SPECS.md#1-4-password-reset) |
| **Sign-out confirm** | — | New `(modal)` — reusable; uses SnackBar pattern (16.3) where applicable |
| Main Shell | shell | Update — auth redirect guard |

### GoRouter behavior
- Unauthenticated → `/login` (protected routes keep `?from=` when safe)
- Authenticated on splash / public auth → restore `from` or `/home`
- Splash is an overlay while session is unknown (URI is kept)

### Exit criteria
Full auth loop works on device; Firestore `users/{uid}` created on first sign-up; session persists after kill + relaunch.

**Status:** Complete in code (1.1–1.6). Firestore rules deployed. Device loop still recommended.

---

## Phase 2 — Catalog Vertical Slice

**Goal:** Browse products and open detail — first real shopping experience. Minimal home; full grid + detail.

**Estimated effort:** ~18–22h

### Features
| ID | Feature |
|---|---|
| 2.1 | Featured products *(minimal horizontal list)* |
| 2.2 | Category shortcuts |
| 3.1 | Category list |
| 3.2 | Product grid by category |
| 3.3 | Product card (reusable widget) |
| 3.4 | Pagination / infinite scroll |
| 3.5 | Empty state — no products |
| 4.1 | Image carousel |
| 4.2 | Product info |
| 4.3 | Variant selection |
| 4.4 | Stock indicator |
| 4.6 | Quantity selector |
| 4.5 | Add to cart *(UI only — cart logic in Phase 3)* |
| 17.1 | Bottom navigation shell *(wire real tabs)* |

**Deferred within phase:** 2.3 banners, 2.4 pull-to-refresh, 3.6 sort → later phases

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Home** | `/home` | New — featured + category shortcuts |
| **Categories** | `/categories` | New — full category list (tab) |
| **Product List** | `/categories/:categoryId` | New — 2-column grid, pagination |
| **Product Detail** | `/products/:id` | New — carousel, info, variants, add-to-cart CTA |
| Main Shell | shell | Update — Home & Categories tabs live |
| **Product Card** | — | New `(widget)` — used on Home, List |
| **Empty state** | — | New `(widget)` — no products |
| **Loading skeleton** | — | New `(widget)` — grid placeholder |

### Exit criteria
User can: Home → category → product grid → product detail. Add-to-cart button fires event (cart screen can still be stub). Pagination loads next page.

**Status:** Complete in code (2.1, 2.2, 3.1–3.5, 4.1–4.6, Home & Categories tabs). Add-to-cart logic completed in Phase 3. Orders / Profile tabs remain placeholders.

---

## Phase 3 — Cart

**Goal:** Full cart management with Firestore sync and badge on bottom nav.

**Estimated effort:** ~12–14h

### Features
| ID | Feature |
|---|---|
| 4.5 | Add to cart *(complete with CartBloc)* |
| 6.1 | View cart items |
| 6.2 | Update quantity |
| 6.3 | Remove item |
| 6.4 | Cart summary |
| 6.5 | Empty cart state |
| 6.6 | Cart badge |
| 6.7 | Proceed to checkout *(nav only — checkout in Phase 4)* |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Cart** | `/cart` | New — line items, summary, checkout CTA |
| **Product Detail** | `/products/:id` | Update — add-to-cart wired to CartBloc; SnackBar "Added to cart" (16.3, 4.5) |
| Main Shell | shell | Update — cart tab + badge count |

### Exit criteria
Add from detail → cart reflects item; qty update/remove syncs to `carts/{uid}`; badge count correct; empty state when cleared; optional undo SnackBar on remove (6.3).

**Status:** Complete in code (4.5 wired, 6.1–6.7). Checkout CTA opens the Phase 4 address step. Device loop done.

---

## Phase 4 — Checkout & Addresses

**Goal:** Complete purchase flow end-to-end through mock payment and order creation.

**Estimated effort:** ~22–26h

### Features
| ID | Feature |
|---|---|
| 7.1 | Address selection |
| 7.2 | Add / edit address |
| 7.3 | Order review |
| 7.4 | Mock payment (Dio → in-app mock; Spark) |
| 7.5 | Create order |
| 7.6 | Order confirmation |
| 7.7 | Checkout error handling |
| 7.8 | Online-only guard |
| 9.4 | Manage addresses *(minimal — needed for checkout)* |

**Note:** Full addresses screen under Profile is completed in Phase 7.

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Checkout** | `/checkout` | New — stepper: Address → Review → Payment |
| **Address Form** | `/checkout/address` | New — add address during checkout |
| **Order Confirmation** | `/checkout/success/:orderId` | New |
| **Cart** | `/cart` | Update — proceed to checkout wired |
| **Checkout error** | — | New `(modal)` |
| **Addresses** | `/profile/addresses` | New *(basic list for reuse in checkout)* |

### Exit criteria
Cart → select/add address → review → mock pay → order doc in Firestore → cart cleared → confirmation screen with order number. Offline blocks payment.

**Status:** Complete in code (7.1–7.8). Mock pay is a Dio interceptor (Spark — no Cloud Functions). Deploy Firestore rules before the device loop.

---

## Phase 5 — Orders & Real-Time Status

**Goal:** Order history and live status tracking on detail screen.

**Estimated effort:** ~14–18h

### Features
| ID | Feature |
|---|---|
| 8.1 | Order history |
| 8.2 | Order detail |
| 8.3 | Real-time order status |
| 8.4 | Status timeline UI |
| 8.5 | Empty orders state |
| 8.6 | Pull-to-refresh — orders |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Orders** | `/orders` | New — paginated list |
| **Order Detail** | `/orders/:orderId` | New — items, address, totals, live timeline |
| **Order Confirmation** | `/checkout/success/:orderId` | Update — "View Order" navigates to detail |
| Main Shell | shell | Update — Orders tab live |

### Exit criteria
Orders list shows user's orders; detail updates when `status` changes in Firestore (test via console); timeline reflects placed → confirmed → shipped → delivered.

**Portfolio milestone:** Full loop Auth → Browse → Cart → Checkout → Orders is demoable.

**Status:** Complete in code (8.1–8.6). Empty state + pull-to-refresh on Orders. Device loop for live status still recommended.

---

## Phase 6 — Search, Sort & Basic Filters

**Goal:** Find products by text and narrow results.

**Estimated effort:** ~12–14h

### Features
| ID | Feature |
|---|---|
| 5.1 | Text search |
| 5.2 | Filter by category |
| 5.3 | Filter by price range |
| 5.4 | Clear filters |
| 5.5 | No results state |
| 3.6 | Basic sort |
| 2.3 | Promotional banners |
| 2.4 | Pull-to-refresh — home |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Search** | `/search` | New — debounced search + results grid |
| **Product List** | `/categories/:categoryId` | Update — sort + basic filters |
| **Home** | `/home` | Update — banners, pull-to-refresh, search entry |
| **Sort sheet** | — | New `(modal)` |
| **Filter sheet** | — | New `(modal)` — category + price (basic) |
| **No results state** | — | New `(widget)` |

### Exit criteria
Search from home; filter and sort on list; clear filters; empty search state.

---

## Phase 7 — Profile

**Goal:** Account management and navigation hub.

**Estimated effort:** ~10–12h

### Features
| ID | Feature |
|---|---|
| 9.1 | View profile |
| 9.2 | Edit profile |
| 9.3 | Avatar upload |
| 9.4 | Manage addresses *(full CRUD, default address)* |
| 9.5 | Profile navigation hub |
| 1.6 | Sign out *(from profile)* |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Profile** | `/profile` | New — hub with links |
| **Edit Profile** | `/profile/edit` | New |
| **Addresses** | `/profile/addresses` | Update — full list, edit, delete, default |
| **Address Form** | `/profile/addresses/add` · `.../edit` | Update — shared with checkout form |
| Main Shell | shell | Update — Profile tab live |

### Exit criteria
Edit name; upload avatar to Storage; manage addresses independently of checkout; sign out from profile.

**Profile hub (9.5) — staged links:**
- Phase 7: **Orders**, **Addresses** (live); **Settings** and **Wishlist** rows visible but added in Phases 8–9
- Phase 8: Settings link active
- Phase 9: Wishlist link active

---

## Phase 8 — Should-Have: Settings & Reviews

**Goal:** App preferences and rating display on catalog.

**Estimated effort:** ~8–10h

### Features
| ID | Feature |
|---|---|
| 15.1 | Dark / light theme |
| 15.2 | Notification toggle *(UI only — FCM in Phase 11)* |
| 15.3 | Sign out (settings) |
| 15.4 | App version display |
| 15.5 | Account info (read-only) |
| 14.1 | Average rating on detail |
| 14.2 | Rating on product card |
| 14.3 | Review count label |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Settings** | `/settings` | New |
| **Product Detail** | `/products/:id` | Update — rating row |
| **Product Card** | — | Update — compact stars |
| **Profile** | `/profile` | Update — link to Settings |

### Exit criteria
Theme persists across restarts; version visible; ratings show on cards and detail.

---

## Phase 9 — Should-Have: Wishlist & Advanced Filters

**Goal:** Save products and richer catalog filtering.

**Estimated effort:** ~12–14h

### Features
| ID | Feature |
|---|---|
| 10.1–10.6 | Wishlist (full module) |
| 11.1–11.4 | Advanced filters |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Wishlist** | `/wishlist` | New |
| **Product Detail** | `/products/:id` | Update — heart toggle |
| **Product List** / **Search** | — | Update — advanced filter sheet, active chips |
| **Filter sheet** | — | Update — tags, in-stock toggle, combined apply |
| **Profile** | `/profile` | Update — Wishlist link |

### Exit criteria
Wishlist add/remove/sync; move to cart; advanced filters combine with existing sort/search.

---

## Phase 10 — Should-Have: Offline Cart

**Goal:** Cart usable offline with clear connectivity feedback.

**Estimated effort:** ~8–10h

### Features
| ID | Feature |
|---|---|
| 13.1–13.6 | Offline cart (full) |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Offline banner** | — | New `(overlay)` — global when disconnected |
| **Cart** | `/cart` | Update — optimistic UI, sync indicator |
| **Checkout** | `/checkout` | Update — offline guard reinforced |
| *(all main screens)* | — | Update — offline banner visible |

### Exit criteria
Cart readable offline after prior sync; changes queue and sync on reconnect; banner shows/hides with connectivity.

---

## Phase 11 — Should-Have: Notifications (FCM)

**Goal:** Push notifications for order status with deep links.

**Estimated effort:** ~10–12h

### Features
| ID | Feature |
|---|---|
| 12.1–12.6 | Notifications (full) |
| 15.2 | Notification toggle *(wire to FCM preference)* |

### Screens

| Screen | Route | New / Update |
|---|---|---|
| **Notification permission** | — | New `(modal)` — explainer before system prompt; optional Home card on first visit per [UI 12.1](./UI_SPECS.md#12-1-fcm-token-registration) |
| **In-app notification** | — | New `(overlay)` — foreground banner |
| **Settings** | `/settings` | Update — notification toggle functional |
| **Order Detail** | `/orders/:orderId` | Update — deep link from push |

### Exit criteria
FCM token saved on login; push on status change opens order detail; foreground banner; permission flow handled gracefully if denied.

---

## Phase ↔ Feature Matrix (complete)

Every numbered item from `FEATURE_BREAKDOWN.md`. **Phase** = primary build phase; *(split)* = continued in another phase.

| ID | Feature | Phase |
|---|---|---|
| **1. Authentication** | | |
| 1.1 | Email/password sign-up | 1 |
| 1.2 | Email/password sign-in | 1 |
| 1.3 | Google Sign-In | 1 |
| 1.4 | Password reset | 1 |
| 1.5 | Session management & auth guard | 1 |
| 1.6 | Sign out | 1 *(modal)*, 7 *(profile)*, 8 *(settings)* |
| **2. Home** | | |
| 2.1 | Featured products | 2 |
| 2.2 | Category shortcuts | 2 |
| 2.3 | Promotional banners | 6 |
| 2.4 | Pull-to-refresh — home | 6 |
| **3. Product Browsing** | | |
| 3.1 | Category list | 2 |
| 3.2 | Product grid by category | 2 |
| 3.3 | Product card (widget) | 2 |
| 3.4 | Pagination / infinite scroll | 2 |
| 3.5 | Empty state — no products | 2 |
| 3.6 | Basic sort | 6 |
| **4. Product Detail** | | |
| 4.1 | Image carousel | 2 |
| 4.2 | Product info | 2 |
| 4.3 | Variant selection | 2 |
| 4.4 | Stock indicator | 2 |
| 4.5 | Add to cart | 2 *(UI)*, 3 *(logic)* |
| 4.6 | Quantity selector | 2 |
| **5. Search & Basic Filters** | | |
| 5.1 | Text search | 6 |
| 5.2 | Filter by category | 6 |
| 5.3 | Filter by price range | 6 |
| 5.4 | Clear filters | 6 |
| 5.5 | No results state | 6 |
| **6. Cart** | | |
| 6.1 | View cart items | 3 |
| 6.2 | Update quantity | 3 |
| 6.3 | Remove item | 3 |
| 6.4 | Cart summary | 3 |
| 6.5 | Empty cart state | 3 |
| 6.6 | Cart badge | 3 |
| 6.7 | Proceed to checkout | 3 |
| **7. Checkout** | | |
| 7.1 | Address selection | 4 |
| 7.2 | Add / edit address | 4 |
| 7.3 | Order review | 4 |
| 7.4 | Mock payment | 4 |
| 7.5 | Create order | 4 |
| 7.6 | Order confirmation | 4 |
| 7.7 | Checkout error handling | 4 |
| 7.8 | Online-only guard | 4 |
| **8. Orders** | | |
| 8.1 | Order history | 5 |
| 8.2 | Order detail | 5 |
| 8.3 | Real-time order status | 5 |
| 8.4 | Status timeline UI | 5 |
| 8.5 | Empty orders state | 5 |
| 8.6 | Pull-to-refresh — orders | 5 |
| **9. Profile** | | |
| 9.1 | View profile | 7 |
| 9.2 | Edit profile | 7 |
| 9.3 | Avatar upload | 7 |
| 9.4 | Manage addresses | 4 *(minimal)*, 7 *(full)* |
| 9.5 | Profile navigation hub | 7 *(partial)*, 8–9 *(complete links)* |
| **10. Wishlist** | | |
| 10.1 | Add to wishlist | 9 |
| 10.2 | Remove from wishlist | 9 |
| 10.3 | Wishlist screen | 9 |
| 10.4 | Wishlist indicator | 9 |
| 10.5 | Move to cart | 9 |
| 10.6 | Empty wishlist state | 9 |
| **11. Advanced Filters** | | |
| 11.1 | Multi-select tags | 9 |
| 11.2 | In-stock only | 9 |
| 11.3 | Combined filters | 9 |
| 11.4 | Active filter chips | 9 |
| **12. Notifications** | | |
| 12.1 | FCM token registration | 11 |
| 12.2 | Token refresh handling | 11 |
| 12.3 | Order status push | 11 |
| 12.4 | Foreground notification | 11 |
| 12.5 | Tap to navigate | 11 |
| 12.6 | Permission request | 11 |
| **13. Offline Cart** | | |
| 13.1 | Firestore offline persistence | 10 |
| 13.2 | Offline cart read | 10 |
| 13.3 | Offline cart writes | 10 |
| 13.4 | Optimistic UI | 10 |
| 13.5 | Offline indicator | 10 |
| 13.6 | Sync status feedback | 10 |
| **14. Reviews (read-only)** | | |
| 14.1 | Average rating on detail | 8 |
| 14.2 | Rating on product card | 8 |
| 14.3 | Review count label | 8 |
| **15. Settings** | | |
| 15.1 | Dark / light theme | 8 |
| 15.2 | Notification toggle | 8 *(UI)*, 11 *(FCM wire)* |
| 15.3 | Sign out (settings) | 8 |
| 15.4 | App version display | 8 |
| 15.5 | Account info (read-only) | 8 |
| **16. Shared UI** | | |
| 16.1 | Loading skeleton | 0 *(stub)*, 2 *(product grid)* |
| 16.2 | Error view | 0 |
| 16.3 | SnackBar / toast | 0 *(pattern)*, 3+ *(usage)* |
| 16.4 | Primary / secondary buttons | 0 |
| **17. Navigation** | | |
| 17.1 | Bottom navigation shell | 0 *(placeholder)*, 2–7 *(tabs live incrementally)* |

**Total: 83 feature items** across 17 modules.

---

## Phase Summary

| Phase | Focus | New screens | Est. hours |
|---|---|---|---|
| 0 | Scaffold | Shell (placeholder) | 8–10 |
| 1 | Auth | Splash, Login, Register, Forgot Password | 10–12 |
| 2 | Catalog slice | Home, Categories, Product List, Product Detail | 18–22 |
| 3 | Cart | Cart | 12–14 |
| 4 | Checkout | Checkout, Address Form, Confirmation, Addresses (basic) | 22–26 |
| 5 | Orders | Orders, Order Detail | 14–18 |
| 6 | Search & filters | Search + modals | 12–14 |
| 7 | Profile | Profile, Edit Profile, Addresses (full) | 10–12 |
| 8 | Settings & reviews | Settings + widget updates | 8–10 |
| 9 | Wishlist & adv. filters | Wishlist + sheet updates | 12–14 |
| 10 | Offline cart | Overlays + cart updates | 8–10 |
| 11 | FCM | Modals/overlays + deep links | 10–12 |
| **Total** | | **~18 navigable screens** | **~144–174h** |

> Hours overlap with polish and testing. Trim Phase 9–11 if behind schedule.

---

## Dependency Graph

```
Phase 0 (Scaffold)
    └── Phase 1 (Auth)
            └── Phase 2 (Catalog)
                    └── Phase 3 (Cart)
                            └── Phase 4 (Checkout + Addresses)
                                    └── Phase 5 (Orders)  ← portfolio milestone
                                            ├── Phase 6 (Search)
                                            ├── Phase 7 (Profile)
                                            └── Phase 8 (Settings & Reviews)
                                                    ├── Phase 9 (Wishlist & Filters)
                                                    ├── Phase 10 (Offline)  ← needs Cart
                                                    └── Phase 11 (FCM)      ← needs Orders
```

---

## What NOT to Build Early

| Item | Wait until |
|---|---|
| Wishlist | Phase 9 |
| FCM / push | Phase 11 |
| Offline cart polish | Phase 10 |
| Advanced filters | Phase 9 (basic filters in Phase 6) |
| Dark theme | Phase 8 |
| Banners / pull-to-refresh on Home | Phase 6 |
| Google Sign-In | Phase 1 is fine, but drop if behind — email-only still demos |
| Full Profile | Phase 7 (addresses minimal in Phase 4 only) |

---

## Suggested Git / Progress Markers

| Tag | After phase |
|---|---|
| `v0.1-scaffold` | 0 |
| `v0.2-auth` | 1 |
| `v0.3-catalog` | 2 |
| `v0.4-cart` | 3 |
| `v0.5-checkout` | 4 |
| **`v1.0-mvp`** | **5** ← portfolio-ready demo |
| `v1.1-search` | 6 |
| `v1.2-profile` | 7 |
| `v1.3-should-have` | 11 |

---

## Document Info

| Field | Value |
|---|---|
| Version | 1.2 |
| Last updated | 2026-09-01 |
| Related | `FEATURE_BREAKDOWN.md`, `UI_SPECS.md`, `ARCHITECTURE.md` |
| Feature items | 83 (see Phase ↔ Feature Matrix) |
