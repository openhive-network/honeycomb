# Honeycomb

## Project Overview

Meta package for the Hive blockchain ecosystem that aggregates and re-exports core @hiveio npm packages with synchronized dependency versions. Ensures version compatibility across the Hive ecosystem.

Repository: https://gitlab.syncad.com/hive/honeycomb.git

## Tech Stack

- **Language**: JavaScript/TypeScript (ES modules only)
- **Package Manager**: pnpm (v9.1.1+)
- **Node.js**: >= 18
- **Module System**: ESM (`type: "module"`)

## Directory Structure

```
honeycomb/
├── src/
│   ├── beekeeper/      # Wallet/signing - browser & Node.js entry points
│   ├── hb-auth/        # Auth with web worker support
│   ├── wax/            # Blockchain data serialization
│   └── workerbee/      # Worker pool management
├── package.json        # Package config with conditional exports
├── pnpm-lock.yaml      # Locked dependencies
└── .npmrc              # GitLab package registry config
```

## Development Commands

This is a meta package with no build/test scripts. All code is re-exports.

```bash
# Install dependencies
pnpm install

# For pnpm users, add to .npmrc:
public-hoist-pattern[]=@hiveio/*
```

## Key Files

- `package.json` - Export mappings and dependency versions
- `src/*/index.js` - Re-export wrappers for each package
- `src/*/index.d.ts` - TypeScript definitions
- `.npmrc` - Points to GitLab registry at `gitlab.syncad.com/api/v4/groups/136/-/packages/npm/`

## Core Dependencies

| Package | Purpose |
|---------|---------|
| @hiveio/beekeeper | Wallet/signing (browser + Node.js) |
| @hiveio/wax | Blockchain serialization |
| @hiveio/hb-auth | Authentication |
| @hiveio/workerbee | Worker pool management |

## Import Patterns

```js
// Via honeycomb (recommended when using multiple @hiveio packages)
import '@hiveio/honeycomb/beekeeper';
import '@hiveio/honeycomb/beekeeper/node';  // Node.js specific
import '@hiveio/honeycomb/wax';
import '@hiveio/honeycomb/hb-auth';
import '@hiveio/honeycomb/hb-auth/worker';  // Web worker
import '@hiveio/honeycomb/workerbee';
```

## Coding Conventions

- ESM only, no CommonJS
- Re-export pattern: `export * from '@hiveio/package'`
- TypeScript definitions alongside JavaScript
- Environment-specific entry points for browser/Node.js when needed

## CI/CD Notes

- Uses GitLab CI (inherited configuration)
- Published to GitLab Package Registry
- Version placeholders in package.json replaced at build time:
  - `LastGitTagPlaceholder.GitHashPlaceholder` → actual version
  - `DistTagPlaceholder` → npm dist-tag
  - `RegistryPlaceholder` → registry URL
