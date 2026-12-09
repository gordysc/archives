---
paths:
  - "**/*.rs"
  - "**/Cargo.toml"
  - "**/rust-toolchain.toml"
  - "**/.cargo/config.toml"
---

# Rust conventions

I am still learning Rust — comment generously, so I can read any file and understand what happens.

- Write a rustdoc `///` doc comment on every function, method, struct, struct field, enum, enum variant, trait, trait method, `impl` block with non-obvious purpose, type alias, `const`, `static`, and macro — public and private alike. Put a `//!` comment at the top of every module and crate root that says what the module is for. Start with a one-line summary sentence. Describe parameters, generic parameters, lifetimes, and the return value in prose, then add the standard rustdoc sections where applicable: `# Errors` (when it returns `Result`), `# Panics` (when it can panic), `# Safety` (on every `unsafe fn` and `unsafe trait`: the invariants the caller must uphold), and `# Examples` for public APIs.
- Inside function bodies, comment the *why* and the mechanics of anything non-obvious: ownership and borrowing (move vs `&T` vs `&mut T` vs `.clone()`, and why a clone is needed), lifetimes and elision (what an explicit `'a` ties together), `Drop` and when values are dropped (end of scope, temporaries, `drop(x)` to release a lock early), `Copy` vs `Clone`, smart pointers and interior mutability (`Box`, `Rc`, `Arc`, `Cell`, `RefCell`, `Mutex`, `RwLock` — and the runtime panic risk of `RefCell::borrow_mut`), the `?` operator and the `From` conversion it performs, pattern matching (match ergonomics, `ref` bindings, `if let` / `let else`, exhaustiveness), traits and generics (`impl Trait` vs `dyn Trait`, static vs dynamic dispatch, trait bounds, associated types, blanket impls), closures and capture (`Fn` / `FnMut` / `FnOnce`, what `move` captures and why), iterators (laziness, `iter` vs `iter_mut` vs `into_iter`, what `collect` builds from type inference), `async` (futures do nothing until awaited, `Send` / `'static` bounds on spawned tasks, holding a lock across `.await`, `Pin`), shadowing and `mut`, visibility (`pub`, `pub(crate)`, `pub(super)`), `Deref` coercion, macros, and any standard-library behavior a newcomer would not know (e.g. `String` cannot be indexed by integer because it is UTF-8 bytes, `as` casts truncate and wrap silently, integer overflow panics in debug but wraps in release, `HashMap` iteration order is random, the `entry` API avoids a double lookup).
- Write a `// SAFETY:` comment directly above every `unsafe` block. Say which invariant makes the code sound and why it holds at that point.
- Do not narrate plain sequential code line-by-line — comment the concepts, not the syntax.
- Prefer the idiomatic Rust construct and say so in a comment when a newcomer might expect another way (e.g. `?` instead of a `match` on every `Result`, iterator chains or `for x in &v` instead of index loops, `Option` instead of sentinel values like `-1` or `null`, an `enum` with data instead of flag integers or magic strings, `&str` / `&[T]` parameters instead of `&String` / `&Vec<T>`, `impl From` instead of ad-hoc conversion functions, `expect("reason")` instead of a bare `unwrap()`, newtypes instead of raw primitives for distinct units or IDs).
- When editing `Cargo.toml`, comment why each dependency exists, what each enabled feature turns on, the difference between `[dependencies]`, `[dev-dependencies]`, and `[build-dependencies]`, and any non-obvious `[profile]`, `[workspace]`, or `edition` setting.
