## MovieApp (iOS) — KMM demo

A minimal SwiftUI app that links to a Kotlin Multiplatform Mobile (KMM) framework. On launch, it initializes the shared module and calls a `/trending` API, then prints the result to the Xcode console.

### Requirements
- **Xcode**: 15+ (iOS 16+ target recommended)
- **KMM toolchain (optional, for rebuilding the framework)**: Android Studio + Kotlin 1.9+, Gradle

### Project structure
- `MovieApp/` — iOS app sources (SwiftUI)
  - `MovieAppApp.swift`, `ContentView.swift`
- `MovieApp.xcodeproj` — Xcode project
- `Frameworks/` (recommended location) — place your KMM `.xcframework` here (e.g., `shared.xcframework`)

### KMM framework linking
This app expects a KMM-generated Apple framework (e.g., `shared.xcframework`) built from your KMM project. See the official guide: [Integrate a KMM framework in an iOS app](https://kotlinlang.org/docs/multiplatform-mobile-integrate-in-existing-app.html).

1. Build the KMM Apple framework from your KMM project:
   - Gradle task examples:
     - `./gradlew :shared:buildXCFramework --configuration-cache`
   - Find the output `.xcframework` under your KMM project’s `shared/build` directory.
2. Copy the resulting `.xcframework` into this repo, e.g. `MovieApp/Frameworks/shared.xcframework`.
3. In Xcode, add the framework:
   - File → Add Files to "MovieApp"… → select `shared.xcframework` → enable "Copy items if needed" → Add to the `MovieApp` target.
   - In the target settings → General → Frameworks, Libraries, and Embedded Content, set the framework to **Embed & Sign**.

### How it works
- On startup, the app initializes the shared KMM module and triggers a `/trending` API request via the KMM-provided client/service.
- The response is printed to the Xcode console for simplicity.

### Example Swift usage
Below is a generic example.

```swift
        let shareKoin = ShareKoin()
        let getMoviesUseCase = shareKoin.getGetMoviesUseCaseIos()
        getMoviesUseCase.invoke(searchQuery:"",onResult:{moviesList in
            print(moviesList)
        },onError:{  error in
            print(error)
        })
```


