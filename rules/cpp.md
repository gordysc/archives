---
paths:
  - "**/*.cpp"
  - "**/*.cc"
  - "**/*.cxx"
  - "**/*.hpp"
  - "**/*.hh"
  - "**/*.hxx"
  - "**/*.h"
  - "**/*.ipp"
  - "**/*.tpp"
  - "**/CMakeLists.txt"
  - "**/*.cmake"
---

# C++ conventions

I am still learning C++ — comment generously, so I can read any file and understand what happens.

- Write a Doxygen `///` doc comment on every class, struct, function, method, member variable, enum, enumerator, and namespace — public and private alike. Use a one-line `@brief`-style summary, then `@param`, `@return`, `@throws`, and `@tparam` where applicable.
- Inside function bodies, comment the *why* and the mechanics of anything non-obvious: ownership and lifetimes (raw pointer vs reference vs `std::unique_ptr` / `std::shared_ptr`, who frees what, dangling-reference risks), RAII and destructor timing, move semantics (`std::move`, rvalue references, what state a moved-from object is in), copy vs move vs reference parameters, `const` correctness, templates and type deduction (`auto`, `decltype`, forwarding references, concepts), lambdas and their capture modes (`[&]` vs `[=]` vs `[this]` and lifetime hazards), virtual dispatch and `override`, operator overloading, iterator invalidation, undefined behavior risks, exception safety and `noexcept`, header vs source split and include order, and any standard-library behavior a newcomer would not know (e.g. why `operator[]` on `std::map` inserts, what `std::string_view` does not own).
- Do not narrate plain sequential code line-by-line — comment the concepts, not the syntax.
- Prefer the idiomatic modern C++ construct and say so in a comment when a newcomer might expect another way (e.g. `std::unique_ptr` / `std::make_unique` instead of `new`/`delete`, range-based `for` instead of index loops, `std::array` / `std::vector` instead of C arrays, `enum class` instead of plain `enum`, `std::optional` instead of sentinel values).
- When editing CMake, comment what each target, `target_link_libraries` visibility (`PUBLIC` / `PRIVATE` / `INTERFACE`), and non-obvious option does.
