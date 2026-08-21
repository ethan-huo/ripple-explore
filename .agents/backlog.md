---
type: Issue
title: Ripple Explore Deferred Work
description: Known temporary integration fixes that should be removed after their upstream causes are resolved.
status: active
---

# Deferred Work

## Remove the ripple-stick-to-bottom distribution patch

`ripple-stick-to-bottom@0.2.0` publishes invalid JavaScript containing the TypeScript-only
`options?` parameter syntax. `patches/ripple-stick-to-bottom.patch` repairs the published client
and server artifacts so current Vite can parse them. Remove the patch and `patchedDependencies`
entry once upstream publishes corrected artifacts.

## Replace the path-dep on unpublished glaze

`@celados/glaze` is `"../glaze"` so `/components/switch` can consume the CSS motion
layer before it is published. Switch to a registry version and drop the path once
`@celados/glaze` is on npm.celados.com. StackBlitz export still will not include
glaze until that publish happens and `open-in-stackblitz.tsrx` adds the import.


## Remove the dependency TSRX query normalizer

`@ripple-ts/vite-plugin@0.3.118` filters transforms with `/\.tsrx$/`, while Vite adds a
`?v=...` query to source-distributed package imports in development. This prevents packages such
as `@celados/ripple-ark` from hydrating even though production builds pass. Remove
`rippleWithQueriedIds` from `vite.config.js` once Ripple accepts queried TSRX module ids.
