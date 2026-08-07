---
title: Ripple Explore Deferred Work
status: active
---

# Deferred Work

## Remove the ripple-stick-to-bottom distribution patch

`ripple-stick-to-bottom@0.2.0` publishes invalid JavaScript containing the TypeScript-only
`options?` parameter syntax. `patches/ripple-stick-to-bottom.patch` repairs the published client
and server artifacts so current Vite can parse them. Remove the patch and `patchedDependencies`
entry once upstream publishes corrected artifacts.
