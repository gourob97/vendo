---
name: flutter-for-native-devs-reference
description: Deeper native↔Flutter mappings and lifecycle notes. Read when SKILL.md is not enough.
---

# Native ↔ Flutter reference

Use this when the user wants more depth than the main skill overview.

## UI & lifecycle

| Concern | iOS | Android | Flutter |
|---|---|---|---|
| Screen | `UIViewController` / SwiftUI `View` | `Activity`/`Fragment` / Composable screen | `Page` widget (often under a route) |
| Subview | `UIView` | `View` / Composable | Child `Widget` |
| Appear | `viewDidAppear` | `onResume` / `DisposableEffect` | Route awareness / `Visibility` — prefer bloc start events over assuming appear APIs |
| Disappear / cleanup | `deinit` / `onDisappear` | `onCleared` / dispose effects | `State.dispose`, cancel stream subs, close blocs provided above |
| Memory | ARC | GC | GC; still dispose controllers/subscriptions |

## State & data

| Concern | iOS | Android | Flutter (Vendo) |
|---|---|---|---|
| Screen state holder | ViewModel / `ObservableObject` | `ViewModel` | Cubit / Bloc |
| UI events | Intent / action | UiEvent | Bloc `Event` |
| One-shot UI effect | Combine subject / delegate | `SharedFlow` / Channel | `BlocListener` (snackbars, navigation side effects) |
| Global session | singleton / app scope | app-scoped VM | Root `AuthBloc` / `CartBloc` |
| Immutable models | `struct` | `data class` | freezed entities/states |

## Navigation

| Concern | iOS | Android | Flutter (Vendo) |
|---|---|---|---|
| Stack | `UINavigationController` | `NavController` | GoRouter stack |
| Tabs | `UITabBarController` | bottom nav + nav graphs | StatefulShellRoute / similar patterns |
| Deep link | universal links | App Links + nav deep links | GoRouter path parsing |
| Pass data | prepare VC / route args | Safe Args | Path params + query; avoid passing huge objects |

## Networking & storage

| Concern | Typical native | Vendo |
|---|---|---|
| REST | URLSession / Retrofit | Dio → Cloud Functions only |
| Realtime DB | custom / Realm listeners | Firestore SDK streams |
| Auth session | Keychain + token refresh | Firebase Auth |
| Images | Kingfisher / Coil | `cached_network_image` in presentation |

## Rebuild mental model

1. State changes (setState / Cubit emit / Bloc emit).
2. Dependent widgets' `build` run again.
3. Flutter diffs new widget tree against old; updates Elements/RenderObjects as needed.
4. **Performance instinct:** push state **down**, use `const` constructors where possible, split widgets so rebuilds stay narrow — similar to skipping recomposition / avoiding full VC reloads.

## Common native-dev mistakes

- Treating `StatefulWidget` as a ViewController god-object (networking + navigation + UI).
- Calling `setState` for domain data that belongs in a Bloc.
- Using `Navigator.push` instead of GoRouter.
- Holding `BuildContext` across `await` without `mounted`.
- Importing Firebase types into widgets or domain.
- Expecting mutable view hierarchies (changing a property on a live widget instance) — change state and rebuild instead.

## Dart notes (short)

- `Future` ≈ Task / suspend function result; `Stream` ≈ AsyncSequence / Flow.
- `null` safety is language-level (like modern Kotlin/Swift).
- `extension` ≈ Swift extensions / Kotlin extensions.
- Codegen (`freezed`, `json_serializable`) is normal in Flutter — run build_runner when adding annotated models.
