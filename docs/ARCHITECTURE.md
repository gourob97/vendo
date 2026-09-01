# Vendo — Architecture Guide

> **Purpose:** Code structure, layering, and conventions for a production-quality Flutter e-commerce app.  
> **Related:** [FEATURE_BREAKDOWN.md](./FEATURE_BREAKDOWN.md) · [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) · [UI_SPECS.md](./UI_SPECS.md)

**Goal:** Build an industry-standard Flutter app within ~150 hours using Firebase, keeping code clean, scalable, and maintainable.

---

## Table of Contents

1. [Stack](#1-stack)
2. [Architecture Overview](#2-architecture-overview)
3. [Dependency Direction](#3-dependency-direction)
4. [Folder Structure](#4-folder-structure)
5. [Feature Modules](#5-feature-modules)
6. [State Management](#6-state-management)
7. [UseCase Rules](#7-usecase-rules)
8. [Repository Rules](#8-repository-rules)
9. [Data Layer](#9-data-layer)
10. [Model Separation](#10-model-separation)
11. [Bloc / Cubit Rules](#11-bloc--cubit-rules)
12. [UI Rules](#12-ui-rules)
13. [Navigation](#13-navigation)
14. [Firebase & Dio](#14-firebase--dio)
15. [Error Handling](#15-error-handling)
16. [Performance](#16-performance)
17. [Feature Isolation](#17-feature-isolation)
18. [Cross-Feature Communication](#18-cross-feature-communication)
19. [Data Flow Examples](#19-data-flow-examples)
20. [Testing Strategy](#20-testing-strategy)
21. [Development Principles](#21-development-principles)
22. [Golden Rules](#22-golden-rules)

---

## 1. Stack

| Concern | Choice | Notes |
|---|---|---|
| Framework | Flutter (latest stable) | iOS + Android |
| State | `flutter_bloc`, `bloc_concurrency` | Bloc for flows; Cubit for simple screens |
| DI | Kiwi | Registration in `core/di/` |
| HTTP | Dio | Mock payment only (Spark interceptor; no Cloud Functions) |
| Routing | GoRouter | Central config in `core/routing/` |
| Backend | Firebase | Auth, Firestore, Storage, FCM — no custom server |
| Models | `freezed`, `json_serializable` | DTOs, entities, states, failures |
| Images | `cached_network_image` | Presentation layer only |

**Rule:** Firestore real-time streams use the Firebase SDK — never poll via Dio.

---

## 2. Architecture Overview

**Pattern:** Feature-first Clean Architecture (simplified, production-optimized).

### Core flow

```
UI (pages/widgets)
  → Bloc/Cubit
    → UseCase (optional)
      → Repository (interface in domain)
        → RepositoryImpl (in data)
          → DataSource (Firebase / Dio)
```

### Layer responsibilities

| Layer | Owns | Must NOT own |
|---|---|---|
| **Presentation** | Widgets, Bloc, UI state | Firebase calls, business rules |
| **Domain** | Entities, repository interfaces, use cases | Flutter widgets, Firebase types |
| **Data** | DTOs, datasources, repository impl, mappers | UI state, BuildContext |

---

## 3. Dependency Direction

```
presentation  →  domain  ←  data
```

- **Domain** is the center — no imports from `data/` or `presentation/`.
- **Data** implements domain repository interfaces.
- **Presentation** depends on domain (and Flutter).

Never import another feature's `data/` or internal `presentation/` files (see [§17](#17-feature-isolation)).

---

## 4. Folder Structure

### Root

```
lib/
  main.dart
  app.dart                    # MaterialApp.router, MultiBlocProvider (app-scoped blocs)
  core/
  shared/
  features/
```

### core/

Global app infrastructure:

```
core/
  di/                         # Kiwi container + registration modules
  routing/                    # GoRouter, routes, auth redirect
  error/                      # Failure, Exceptions, mappers
  network/                    # Dio client, interceptors, endpoints
  constants/
  utils/
```

### shared/

Reusable across features:

```
shared/
  widgets/                    # ProductCard, ErrorView, SnackBar, skeletons (UI spec §16)
  theme/                      # AppTheme, colors, typography
  extensions/
```

**Widget placement rule:**
- Used in **3+ features** → `shared/widgets/` (e.g. `ProductCard`)
- Used in **one feature only** → `features/<name>/presentation/widgets/`

### Feature structure

Each feature is fully isolated:

```
features/<feature_name>/
  data/
    models/                   # DTOs (Firestore shape)
    datasources/
    repositories/             # RepositoryImpl
    mappers/                  # DTO ↔ Entity
  domain/
    entities/
    repositories/             # Abstract repository interfaces
    usecases/                 # Optional — only when justified
  presentation/
    bloc/
    pages/
    widgets/
```

Use **`pages/`** consistently (not `screens/`).

---

## 5. Feature Modules

| Module | Responsibility |
|---|---|
| `auth` | Sign-in, sign-up, Google, session, password reset |
| `home` | Featured products, category shortcuts, banners |
| `products` | Category list, product grid, detail, variants |
| `search` | Text search, basic filters, sort *(may nest under `products/` if preferred)* |
| `cart` | Cart CRUD, badge, Firestore sync |
| `checkout` | Address step, review, mock payment, order creation |
| `orders` | Order history, detail, real-time status stream |
| `profile` | View/edit profile, avatar upload |
| `wishlist` | Add/remove, wishlist screen |
| `settings` | Theme, notification toggle, version, sign out |

`notifications` (FCM) can be a thin `core/` service or a small feature — token registration is not a full UI module.

---

## 6. State Management

- **Bloc/Cubit** for all feature state.
- **UI must not contain business logic** — only render state and dispatch events.
- **App-scoped blocs** (root `MultiBlocProvider` in `app.dart`):
  - `AuthBloc` — session drives GoRouter redirect
  - `CartBloc` — badge count on bottom nav, add-from-detail
- **Feature-scoped blocs** — provided at route level:
  - `ProductListBloc`, `CheckoutBloc`, `OrderDetailBloc`, etc.

### Bloc vs Cubit

| Use **Cubit** | Use **Bloc** |
|---|---|
| Product detail load | Auth, cart, checkout |
| Edit profile save | Product list + pagination |
| Wishlist toggle | Search (debounced events) |
| Simple one-shot actions | Order detail (Firestore stream) |

### Async states

Every feature state must handle:
- **loading** (initial or `loadingMore` for pagination)
- **success / loaded**
- **error** (typed `Failure`, user-friendly message)

Use `freezed` sealed classes for states and events.

### Real-time streams (orders)

`OrderDetailBloc` subscribes to `repository.watchOrder(id)`:

- Use `emit.forEach` or `emit.onEach` in an event handler.
- Cancel subscription in `bloc.close()`.
- Use `bloc_concurrency.restartable()` when navigating between order IDs quickly.

---

## 7. UseCase Rules

**UseCases are optional — not mandatory.**

### Use a UseCase when:
- Business logic is complex (checkout orchestration)
- Multiple repositories are involved (`PlaceOrderUseCase` → order + cart + payment)
- Logic is reused in multiple places

### Do NOT use a UseCase for:
- Simple CRUD that only forwards to a repository
- Trivial `getProducts()` → `repository.getProducts()`

| Good | Bad |
|---|---|
| `PlaceOrderUseCase` | `GetProductsUseCase` |
| `ProcessPaymentUseCase` | `GetCartUseCase` |
| `ValidateCheckoutUseCase` | `SignInUseCase` *(AuthBloc → AuthRepository is enough)* |

---

## 8. Repository Rules

Repositories are the **only** bridge between domain and external systems.

### Responsibilities
- Abstract Firebase / Dio behind interfaces
- Map DTO → domain entity
- Map exceptions → `Failure`
- Expose `Future` and `Stream` APIs — no Firebase types in return types

### Rules
- Interface in `domain/repositories/`
- Implementation in `data/repositories/`
- Never expose Firestore `DocumentSnapshot` to Bloc or UI

---

## 9. Data Layer

### DataSources

| DataSource | Client |
|---|---|
| `AuthRemoteDataSource` | `firebase_auth` |
| `FirestoreProductDataSource` | `cloud_firestore` |
| `FirestoreCartDataSource` | `cloud_firestore` |
| `FirestoreOrderDataSource` | `cloud_firestore` |
| `StorageDataSource` | `firebase_storage` |
| `PaymentApiDataSource` | **Dio** → mock `processPayment` interceptor |
| `FcmDataSource` | `firebase_messaging` |

### Rules
- DataSource = raw I/O only — no business logic
- No UI models in data layer
- Enable Firestore offline persistence in app init (not in UI)

---

## 10. Model Separation

| Type | Layer | Purpose |
|---|---|---|
| **DTO** | `data/models/` | Mirrors Firestore JSON (`Timestamp`, nullable fields) |
| **Entity** | `domain/entities/` | Clean types (`DateTime`, enums, money as `int` cents) |
| **Bloc State** | `presentation/bloc/` | UI-ready state unions |

**Skip a separate UI model layer** for this project — entities + freezed states are enough.

### Mapping

```
Firestore Map → DTO.fromJson() → mapper.toEntity() → Entity
```

Never pass raw `Map<String, dynamic>` or Firebase snapshots to the presentation layer.

---

## 11. Bloc / Cubit Rules

Each Bloc:
1. Receives events (or Cubit methods)
2. Calls repository or use case
3. Emits states

### Naming

```
AuthBloc / AuthEvent / AuthState
CartBloc
ProductListBloc
CheckoutBloc
OrderDetailBloc
```

### Rules
- No `FirebaseFirestore.instance` in Bloc
- No `BuildContext` in Bloc
- Map `Failure` → error state; let UI listen via `BlocListener` for SnackBars
- Use `buildWhen` / `BlocSelector` to limit rebuilds (e.g. cart badge count only)

### Pagination

Keep cursor (`DocumentSnapshot` or last doc ID) in **Bloc state**, not in the widget.

---

## 12. UI Rules

- UI is **dumb** — no business logic, no repository calls
- Split widgets **>150 lines**
- Prefer `const` constructors where possible
- Avoid heavy work in `build()`
- Loading / error / empty states on every data-driven screen (see [UI_SPECS.md](./UI_SPECS.md))
- Shared components: [UI spec §16](./UI_SPECS.md#16-shared-ui-components)

---

## 13. Navigation

**GoRouter** — config in `core/routing/`.

### Rules
- No `Navigator.push` in widgets — use `context.go` / `context.push`
- Auth redirect in router: unauthenticated → `/login`
- Shell route for bottom nav (5 tabs)
- **Pass only IDs in routes** — `/products/:id`, `/orders/:orderId`
- Do not pass large objects via `extra`

### Route ownership

| Area | Example routes |
|---|---|
| Auth | `/`, `/login`, `/register`, `/forgot-password` |
| Catalog | `/home`, `/categories`, `/categories/:categoryId`, `/products/:id` |
| Cart / checkout | `/cart`, `/checkout`, `/checkout/success/:orderId` |
| Orders | `/orders`, `/orders/:orderId` |
| Profile | `/profile`, `/profile/edit`, `/profile/addresses` |
| Other | `/search`, `/wishlist`, `/settings` |

Full list: [IMPLEMENTATION_ORDER.md § Screen Inventory](./IMPLEMENTATION_ORDER.md#screen-inventory-full-app).

---

## 14. Firebase & Dio

### Firebase SDK (primary)

- Auth, Firestore CRUD, Firestore `snapshots()` streams, Storage upload, FCM
- Accessed **only** through DataSources

### Dio (secondary)

- Mock payment: `POST /processPayment` answered locally by `MockPaymentInterceptor` (Spark; Cloud Functions need Blaze)
- Future: promo validation, admin triggers (Blaze Functions if you ever upgrade)
- Auth interceptor attaches Firebase ID token
- **Do not** use Dio for Firestore reads

### Security (client architecture)

- Client creates orders and reads own data
- Order **status** updates are denied to client in Firestore rules (console / Function for demo)
- Design repositories assuming the client cannot trust its own writes for admin fields

---

## 15. Error Handling

### Failure types (`core/error/failures.dart`)

| Failure | When |
|---|---|
| `NetworkFailure` | No connection, timeout |
| `AuthFailure` | Invalid credentials, expired session |
| `ServerFailure` | Firestore/Dio 5xx |
| `NotFoundFailure` | Product or order missing |
| `StockFailure` | Quantity exceeds available stock |
| `PaymentFailure` | Mock payment rejected |
| `PermissionFailure` | Firestore rules denied |
| `UnknownFailure` | Fallback |

### Flow

```
DataSource throws AppException
  → Repository catches → returns Failure (or throws Failure)
    → Bloc emits error state
      → UI: BlocListener (SnackBar) or ErrorView with retry
```

**No raw `try/catch` in widgets.** No `FirebaseException` in presentation layer.

---

## 16. Performance

- **Pagination** — cursor-based, page size 20 (products) / 15 (orders)
- **Images** — `cached_network_image`; thumbnails in lists, full images on detail
- **Offline** — Firestore persistence enabled; checkout requires online
- **Rebuilds** — `const` widgets, `buildWhen`, `BlocSelector`
- **Lists** — `ListView.builder` / `GridView.builder` only
- **Money** — store as `int` cents in Firestore and entities

---

## 17. Feature Isolation

- **No feature imports another feature's internal files**
- Forbidden: `import '../../products/data/models/product_dto.dart'`
- Allowed: `import '../../../../shared/widgets/product_card.dart'`
- Allowed: dispatching events on app-scoped `CartBloc` from a product page

Each feature could be extracted to a package later — structure for that from day one.

---

## 18. Cross-Feature Communication

| Need | Pattern |
|---|---|
| Add to cart from product detail | `context.read<CartBloc>().add(AddItem(...))` |
| Auth change → router redirect | `GoRouter` listens to `AuthBloc` stream |
| Order placed → clear cart | `PlaceOrderUseCase` or `CheckoutBloc` orchestrates cart + order repos |
| Wishlist on product detail | Feature-scoped `WishlistCubit` or dedicated repo call from product bloc |

**Never** reach into another feature's repository implementation directly.

---

## 19. Data Flow Examples

### Add to cart

```
ProductPage
  → CartBloc.add(AddToCartItem)
    → CartRepository.addItem()
      → FirestoreCartDataSource.updateCart()
```

### Place order (checkout)

```
CheckoutPage
  → CheckoutBloc.add(SubmitOrder)
    → PlaceOrderUseCase
      → OrderRepository.createOrder()
      → PaymentRepository.processPayment()   // Dio (Spark mock interceptor)
      → CartRepository.clearCart()
    → emit CheckoutSuccess(orderId)
```

### Real-time order status

```
OrderDetailPage
  → OrderDetailBloc.add(WatchOrder(id))
    → OrderRepository.watchOrder(id)   // Firestore stream
      → emit OrderDetailLoaded(order) on each snapshot
```

---

## 20. Testing Strategy

Focus on high value, low volume:

| Layer | What to test |
|---|---|
| Repositories | DTO mapping, error mapping, query logic |
| Use cases | `PlaceOrderUseCase` orchestration |
| Blocs | `blocTest` — cart, checkout, order stream |
| Widgets | Critical paths only (optional) |

Do **not** over-test UI layouts. Use `mocktail` for repository mocks.

---

## 21. Development Principles

- Prefer **simplicity** over abstraction
- Avoid premature optimization
- Refactor when pain appears — not in advance
- Keep architecture **consistent**, not **complex**
- Match conventions in existing features before inventing new patterns
- One vertical slice end-to-end before polishing peripheral features

Build order: [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md)

---

## 22. Golden Rules

| Layer | Rule |
|---|---|
| **UI** | Presentation only — render state, dispatch events |
| **Bloc** | State orchestration — call repo/use case, emit states |
| **UseCase** | Business rules when complexity warrants it — optional |
| **Repository** | Data abstraction — map DTOs, handle errors |
| **DataSource** | External I/O only — Firebase or Dio |

**If unsure:** follow an existing feature's folder layout. When adding a new pattern, update this doc.

---

## Document Info

| Field | Value |
|---|---|
| Version | 1.0 |
| Last updated | 2026-07-02 |
| Cursor rule | `.cursor/rules/vendo-architecture.mdc` (summary) |
