//
//  Question.swift
//  ios-trivia
//
//  Created by Brandon Jenniges on 3/14/26.
//

struct Question {
    let question: String
    let answer: String
}

let interviewQuestions: [Question] = [
    Question(
        question: "What is the difference between `struct` and `class` in Swift?",
        answer: "Structs are value types (copied on assignment) while classes are reference types (shared references). Classes support inheritance; structs do not. Classes require manual memory management via ARC; structs are stack-allocated and automatically managed."
    ),
    Question(
        question: "What is ARC (Automatic Reference Counting)?",
        answer: "ARC automatically tracks and manages memory usage of class instances. It increments a retain count when a reference is created and decrements it when the reference is released. When the count reaches zero, the object is deallocated."
    ),
    Question(
        question: "What is a retain cycle and how do you prevent it?",
        answer: "A retain cycle occurs when two objects hold strong references to each other, preventing either from being deallocated. Prevent it using `weak` or `unowned` references — `weak` is optional and becomes nil when the object is deallocated; `unowned` is non-optional and assumes the object always exists."
    ),
    Question(
        question: "What is the difference between `weak` and `unowned` references?",
        answer: "`weak` references are optional and automatically set to nil when the referenced object is deallocated. `unowned` references are non-optional and assumed to always have a value — accessing an unowned reference after deallocation causes a crash."
    ),
    Question(
        question: "What are optionals in Swift?",
        answer: "Optionals represent a value that may or may not exist. Declared with `?` (e.g., `String?`), they wrap a value in an enum with two cases: `.some(value)` or `.none`. Unwrapped using `if let`, `guard let`, `??` (nil-coalescing), or `!` (force unwrap, risky)."
    ),
    Question(
        question: "What is the difference between `@escaping` and non-escaping closures?",
        answer: "A non-escaping closure is called within the function it's passed to and cannot outlive it. An `@escaping` closure can outlive the function — stored for later execution (e.g., async callbacks). `@escaping` requires capturing `self` explicitly."
    ),
    Question(
        question: "What is `DispatchQueue` and when would you use it?",
        answer: "DispatchQueue manages the execution of tasks concurrently or serially on threads. Use `DispatchQueue.main` for UI updates (main thread), and `DispatchQueue.global()` for background work. Tasks can be dispatched `async` (non-blocking) or `sync` (blocking)."
    ),
    Question(
        question: "What is the difference between `frame` and `bounds` in UIKit?",
        answer: "`frame` describes a view's position and size in its parent's coordinate system. `bounds` describes a view's position and size in its own coordinate system (origin is usually 0,0). Changing `bounds` affects scroll offset and transforms."
    ),
    Question(
        question: "What is `@State` in SwiftUI?",
        answer: "`@State` is a property wrapper that gives a SwiftUI view ownership of a piece of mutable value-type data. When the value changes, SwiftUI re-renders the view. It should be marked `private` and is only for use within the view that owns it."
    ),
    Question(
        question: "What is the difference between `@ObservedObject` and `@StateObject` in SwiftUI?",
        answer: "`@StateObject` creates and owns the object — it persists across view re-renders. `@ObservedObject` receives an externally-owned object — the view does not own it and it may be recreated. Use `@StateObject` when the view creates the object; `@ObservedObject` when it's injected."
    ),
    Question(
        question: "What is `Codable` in Swift?",
        answer: "`Codable` is a type alias for `Encodable & Decodable`. Types conforming to it can be encoded to/from external representations like JSON using `JSONEncoder` and `JSONDecoder`. Swift can synthesize conformance automatically if all properties are also `Codable`."
    ),
    Question(
        question: "What is the difference between `map`, `flatMap`, and `compactMap`?",
        answer: "`map` transforms each element. `compactMap` transforms and removes nil results (unwraps optionals). `flatMap` on sequences flattens a nested sequence; on optionals it chains optional-returning operations (like `map` but flattens the optional)."
    ),
    Question(
        question: "What is a protocol in Swift?",
        answer: "A protocol defines a blueprint of methods, properties, and requirements that a conforming type must implement. Protocols enable polymorphism without inheritance. They can have default implementations via extensions and support associated types for generics."
    ),
    Question(
        question: "What is `URLSession` and how do you use it?",
        answer: "`URLSession` is the API for making HTTP requests. Use `URLSession.shared.dataTask(with:completionHandler:)` for basic requests, or `async/await` with `URLSession.shared.data(from:)`. It handles caching, authentication, and background transfers."
    ),
    Question(
        question: "What is the app lifecycle in iOS (UIKit)?",
        answer: "Key states: Not Running → Inactive → Active → Background → Suspended. `AppDelegate` methods handle transitions: `applicationDidBecomeActive`, `applicationWillResignActive`, `applicationDidEnterBackground`, `applicationWillEnterForeground`, `applicationWillTerminate`."
    ),

    // MARK: - Swift Structured Concurrency
    Question(
        question: "What is Swift Structured Concurrency?",
        answer: "Structured concurrency (introduced in Swift 5.5) ties the lifetime of async tasks to a lexical scope. Tasks spawned within a scope (via `async let` or `TaskGroup`) are automatically cancelled and awaited when that scope exits. It replaces callback pyramids with linear `async/await` code and provides a clear parent-child task hierarchy with automatic cancellation propagation."
    ),
    Question(
        question: "What is the difference between `async let` and `TaskGroup`?",
        answer: "`async let` creates a fixed number of child tasks known at compile time and runs them concurrently — results are awaited at the point of use. `TaskGroup` creates a dynamic number of child tasks at runtime using `withTaskGroup` or `withThrowingTaskGroup`. Use `async let` for a small, known set; `TaskGroup` when the count is data-driven."
    ),
    Question(
        question: "What is `Sendable` in Swift?",
        answer: "`Sendable` is a marker protocol indicating a type is safe to share across concurrency boundaries (actors, tasks, threads) without data races. Value types with `Sendable` properties conform automatically. Classes must be `final` with immutable storage or internal synchronization. The compiler enforces `Sendable` at actor boundaries and `@Sendable` closure sites."
    ),
    Question(
        question: "What is actor reentrancy?",
        answer: "An actor serializes access to its state, but it can be reentrant: when an actor method hits an `await`, it suspends and the actor can execute other pending work. This means state can change between the suspension point and resumption. Guard against this by re-checking invariants after every `await` or by doing all state mutations before the first suspension."
    ),
    Question(
        question: "What is the difference between `actor` and `@MainActor`?",
        answer: "`actor` is a custom reference type that serializes access to its mutable state on an unspecified executor (any thread). `@MainActor` is a global actor that serializes work on the main thread — used for UI updates. Mark a class, method, or property `@MainActor` to guarantee it always runs on the main thread."
    ),
    Question(
        question: "What is `Task` in Swift Concurrency and when do you use it?",
        answer: "`Task` creates an unstructured async unit of work that runs concurrently. Use `Task { }` to bridge from a synchronous context into async (e.g., in a SwiftUI `.task` modifier replacement or `viewDidLoad`). Unlike structured child tasks, a `Task` is not automatically cancelled when the creating scope exits — you must cancel it manually via `task.cancel()`."
    ),
    Question(
        question: "How does task cancellation work in Swift Concurrency?",
        answer: "Cancellation is cooperative. Calling `task.cancel()` sets a cancellation flag; the task is not forcibly stopped. Check `Task.isCancelled` or call `try Task.checkCancellation()` (throws `CancellationError`) at suspension points. Many system APIs like `URLSession.data(from:)` automatically throw on cancellation. Cancellation propagates to child tasks automatically in structured concurrency."
    ),

    // MARK: - Swift Language
    Question(
        question: "What is Copy-on-Write (CoW) in Swift?",
        answer: "CoW is an optimization for value types like `Array`, `Dictionary`, and `String`. Multiple variables can share the same underlying buffer until one of them is mutated — at that point, a unique copy is made for the mutating variable. This makes assignment cheap (no immediate copy) while preserving value-type semantics. Custom types can implement CoW using `isKnownUniquelyReferenced`."
    ),
    Question(
        question: "What is a `@resultBuilder` in Swift?",
        answer: "`@resultBuilder` (formerly `@_functionBuilder`) is an attribute that transforms a block of statements into a single value using static `buildBlock` methods. SwiftUI's `ViewBuilder` is the most common example — it lets you list views in a closure and composes them into a `TupleView`. Useful for DSLs."
    ),
    Question(
        question: "What is the difference between `some` and `any` in Swift?",
        answer: "`some Protocol` (opaque type) hides the concrete type but the compiler knows it at compile time — enabling performance optimizations and type inference. `any Protocol` (existential) erases the concrete type at runtime, allowing heterogeneous collections but with a heap-allocation overhead. Prefer `some` for return types; use `any` when you need true runtime polymorphism."
    ),
    Question(
        question: "What are property wrappers in Swift?",
        answer: "Property wrappers add a layer of logic around a stored property by wrapping it in a struct/class annotated with `@propertyWrapper` that provides a `wrappedValue`. They can also expose a `projectedValue` (accessed via `$`). Examples: `@State`, `@Published`, `@AppStorage`. They reduce boilerplate for repeated get/set patterns."
    ),
    Question(
        question: "What is `@Published` and how does it work?",
        answer: "`@Published` is a property wrapper from Combine that automatically creates a `Publisher` for a property. When the value changes, it emits the new value to subscribers before the property is updated (via `willSet`). It's typically used with `ObservableObject` to trigger SwiftUI view updates via `@ObservedObject` or `@StateObject`."
    ),

    // MARK: - Architecture & Patterns
    Question(
        question: "What is dependency injection and why is it useful in iOS?",
        answer: "Dependency injection means providing an object's dependencies from the outside rather than creating them internally. This decouples components, making them independently testable (inject mocks), configurable, and reusable. Common approaches in iOS: initializer injection, property injection, and environment-based injection (SwiftUI's `@Environment`)."
    ),
    Question(
        question: "What is the difference between MVC and MVVM in iOS?",
        answer: "MVC (Model-View-Controller): the controller mediates between model and view but often becomes a 'Massive View Controller' as it handles network calls, formatting, and lifecycle. MVVM (Model-View-ViewModel): the ViewModel exposes formatted state and handles business logic; the View binds to it reactively (via Combine or `@Observable`). MVVM is more testable because the ViewModel has no UIKit/SwiftUI dependency."
    ),
    Question(
        question: "What is the Coordinator pattern in iOS?",
        answer: "The Coordinator pattern extracts navigation logic out of view controllers into dedicated Coordinator objects. Each coordinator owns a navigation controller and decides which screen to show next. This makes view controllers reusable (they don't know about other screens) and navigation flows easy to test and change independently."
    ),
]
