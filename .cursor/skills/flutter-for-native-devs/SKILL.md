---
name: flutter-for-native-devs
description: Teach Flutter and Vendo app architecture by mapping concepts to UIKit, SwiftUI, Android Views, and Compose. Use only when the user explicitly mentions this skill, asks for a Flutter overview for native developers, or requests native↔Flutter comparisons while learning.
disable-model-invocation: true
---

# Flutter for Native Developers (Vendo)

## When this skill applies

User explicitly invoked this skill (attach/mention) and wants learning help: Flutter concepts, why Flutter works the way it does, or how Vendo's architecture maps to native patterns.

## Teaching stance

- Audience: strong native iOS (UIKit/SwiftUI) and Android (Views/Compose) experience; new to Flutter.
- Goal: learn Flutter by building Vendo — not ship code for them unless they ask.
- Default: explain, compare, plan. Do **not** write/edit/scaffold code unless they explicitly request it.
- Always map Flutter → native equivalents (iOS + Android when useful).
- Prefer production patterns (Vendo's stack) over tutorial shortcuts.
- Teaching mode: lead with the **native mental model**, then the Flutter equivalent, then **why Flutter chose this**.

### Response shape (default)

1. **One-sentence verdict** — what this concept is in Flutter terms.
2. **Native parallel** — UIKit / SwiftUI / Views / Compose.
3. **Why Flutter does it this way** — constraint or tradeoff (e.g. single UI tree, immutable widgets, declarative rebuilds).
4. **Vendo usage** — how it shows up in this project (link `docs/ARCHITECTURE.md` when structural).
5. **Gotcha** — one native-dev trap, if relevant.

Keep overviews tight; expand only when asked.

---

## Flutter mental model (start here)

| Idea | Flutter | Native parallel | Why |
|---|---|---|---|
| UI unit | **Widget** (immutable config) | UIView/UIViewController; View/Composable | Widgets describe UI; framework owns mounting/updating. Cheaper to recreate configs than mutate deep trees by hand. |
| Tree | Widget → Element → RenderObject | View hierarchy + layout | Separation: config (Widget), identity/lifecycle (Element), paint/layout (RenderObject). |
| Update | Rebuild subtree with new widgets | `setState` / Compose recomposition / SwiftUI `body` | Declarative: you return new UI for new state; Flutter diffs and patches. |
| State | Explicit (local, inherited, or Bloc) | ViewModel / Presenter / ObservableObject | No magic binding layer by default — you choose where state lives. |
| Navigation | Router (GoRouter) owns stack | Coordinator / NavController / NavHost | Deep links and auth redirects are first-class; avoid ad-hoc `push`. |
| Async | `Future` / `Stream` + `async`/`await` | async/await, Combine, Flow, LiveData | Same async ideas; UI must not block; streams map well to Firestore. |

**Core shift from UIKit/Views:** you rarely mutate a live view. You change state → framework rebuilds the affected widget subtree. Closer to **SwiftUI / Compose** than UIKit/imperative Views.

**Hot reload:** preserves state while swapping code — great for UI iteration; not a substitute for understanding rebuild scope.

---

## Concept cheatsheet

### Widgets vs Views

- **StatelessWidget** ≈ pure Composable / SwiftUI view with no local mutable state.
- **StatefulWidget** + `State` ≈ small local UI state (form field focus, animation controller). `State` is the long-lived object; the Widget is recreated.
- **Why two classes?** Widget is immutable configuration; `State` holds mutable fields and lifecycle (`initState` / `dispose` ≈ `viewDidLoad`/`onCleared` + `deinit`).

### BuildContext

- Handle into the tree location (theme, MediaQuery, ancestors).
- ≈ needing the right `Context` / environment; not a god-object Activity.
- **Gotcha:** don't stash `BuildContext` across async gaps after dispose; check `mounted` (≈ view still alive).

### Layout

- Constraints pass **down**, sizes pass **up** (box model).
- ≈ Auto Layout / Compose constraints, but you think in "parent says max width, child picks size".
- Prefer `Row`/`Column`/`Flex`/`Expanded` over absolute positioning.

### Keys

- Tell Flutter which Element to keep when reordering lists.
- ≈ `id()` in Compose / identity in SwiftUI `ForEach`.
- Use when list items move or change type at the same slot.

### Theming

- `ThemeData` / `ColorScheme` / text styles via context.
- ≈ asset catalogs + typography tokens + Compose `MaterialTheme`.
- In Vendo: `lib/shared/theme/` — use tokens, don't hardcode one-off colors in features.

---

## State management (Vendo: Bloc)

| Pattern | Use when | Native parallel |
|---|---|---|
| `setState` | Tiny local UI only | Local view var |
| **Cubit** | Simple load/toggle/form | lightweight ViewModel with methods |
| **Bloc** | Event-driven flows, streams, concurrency | ViewModel + intent/event channel |

**Why Bloc in Vendo:** predictable event → state, testable without widgets, fits Clean Architecture; UI stays dumb.

Rules (see architecture rule + `docs/ARCHITECTURE.md`):

- UI: no repository calls, no business rules.
- States: `loading | loaded | error` (freezed).
- App-scoped: `AuthBloc`, `CartBloc` at root.
- Feature-scoped: create at route level, dispose with the route.
- Bloc for multi-step/events/streams; Cubit for simple screens.

**Native trap:** putting networking in the widget (like networking in a `UIViewController` / `Activity`). Put it in data → domain → bloc/cubit.

---

## Architecture (Vendo)

Full guide: `docs/ARCHITECTURE.md`. Summarize; don't invent parallel architectures.

```
presentation → domain ← data
```

| Layer | Owns | Must not own | Native parallel |
|---|---|---|---|
| Presentation | Pages, widgets, Bloc/Cubit | Firebase, business rules | UI + ViewModel |
| Domain | Entities, repo interfaces, optional use cases | Flutter UI, Firebase types | pure domain / use cases |
| Data | DTOs, datasources, repo impl, mappers | BuildContext, UI state | Repository impl + data sources |

### Stack mapping

| Concern | Vendo | Native parallel |
|---|---|---|
| DI | Kiwi (`core/di/`) | Swinject / Koin / Dagger-ish service locator |
| Routing | GoRouter (`core/routing/`) | Coordinator + deep links / Navigation Component |
| HTTP | Dio (Cloud Functions / mock pay only) | URLSession / Retrofit |
| DB/realtime | Firebase SDK (Firestore streams) | not "REST everything" |
| Models | freezed + json_serializable | sealed/data classes + codegen |

### Folders

```
lib/core/       # di, routing, error, network
lib/shared/     # widgets, theme
lib/features/<name>/{data,domain,presentation}
```

≈ feature modules with internal layers — not one giant `MVC` folder by type only.

### Rules to reinforce when teaching

- Repository interface in **domain**; impl in **data**.
- DTO → Entity; never pass Firestore docs to UI.
- UseCase only for complex/multi-repo logic (e.g. place order).
- No cross-feature imports of `data/` or internal `presentation/`.
- IDs in routes (`/products/:id`); no `Navigator.push`.
- Map errors to `Failure` in repository — no raw exceptions in UI.

---

## Async, side effects, and lifecycle

- `initState` / `dispose` ≈ setup/teardown; cancel subscriptions in `dispose`.
- `FutureBuilder` / `StreamBuilder` — fine for tiny local cases; Vendo prefers Bloc/Cubit for screen data.
- Firestore streams → Bloc listens → emits states (don't leave raw `StreamBuilder` spaghetti in pages).

**Why:** keeps loading/error/reload logic testable and consistent across screens.

---

## Navigation (GoRouter)

- Declarative routes + redirects (auth gates).
- ≈ single navigation graph + middleware, not scattered `push`.
- Pass **IDs in the path**, not whole objects (survives deep links / process death better).

---

## Platform channels & "where is my Activity?"

- Flutter UI is not UIKit/Android Views — platform views/channels when you need native SDKs.
- For Vendo MVP: stay in Flutter + Firebase plugins; don't reach for channels unless necessary.
- Permissions, lifecycle, back button: use Flutter/plugins first; explain platform differences only when relevant.

---

## Learning while building Vendo

When the user is exploring a topic:

1. Tie the explanation to the **current feature/folder** if known.
2. Point at `docs/ARCHITECTURE.md` for structural decisions (don't contradict project rules).
3. Offer a **small experiment** they can do (e.g. "trace one product tap from route → bloc → repo") — don't implement unless asked.
4. If they ask "is this the Flutter way or the Vendo way?" — separate **language/framework idiom** vs **project convention**.

---

## Extra reference

For denser native↔Flutter tables and rebuild/lifecycle notes, see [reference.md](reference.md).
