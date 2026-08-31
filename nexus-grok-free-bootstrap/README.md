# NEXUS Grok-like Free Bootstrap

This package sets up a lawful, provider-neutral Android AI experience using the open-source EchoFlow client. It does **not** root, patch, crack, or bypass paid Grok/xAI entitlements.

## Verified upstream baseline

- Project: `adityavardhansharma/EchoFlow`
- Release: `v5.2.1`
- Release date: 2026-08-30
- Android package: `com.echoflow`
- Minimum Android: 24
- Architecture: arm64 release APK
- Official APK SHA-256: `614f09ac33c7a52186135cc7f0733d9262b1cde3b079b707ed49e0ff0d98ec97`

EchoFlow 5.2.1 includes **EchoCrawl**, a no-API-key web-search option. It can also use on-device models, OpenRouter, Ollama/LAN, OpenAI-compatible endpoints, and official xAI API access if you separately have an xAI API key.

## Fastest setup on Android + Termux

1. Open Termux.
2. Run `bash nexus-grok-free-bootstrap/install-echoflow.sh` from this repo checkout.
3. Android opens the official APK installer.
4. In EchoFlow: `Settings -> Web search -> EchoCrawl`.
5. Set `Use search with -> Both`.
6. For zero-subscription model usage, choose `Settings -> Models -> On-device`, or connect your own local Ollama/OpenAI-compatible endpoint.
7. Optionally use `nexus-search-system-prompt.txt` as your custom/system instruction.

## EchoCrawl limitation

EchoCrawl is a free, no-key fallback intended for ordinary chat search. It is rate-limited by network IP and returns shorter snippets than keyed providers. It is not the search backend for Data Agent, Browser Flow, or Deep Research.

## GitHub-focused searching

Useful requests include:

- `Search GitHub for open-source Android AI clients that support local models. Prefer active MIT/Apache projects.`
- `Search only site:github.com for <topic>. Compare license, last update, Android compatibility, and build steps.`
- `Find the smallest maintained GitHub project that can solve <problem> without a paid API.`

## Boundary

The goal is the useful part of a premium AI experience—chat, web search, local models, provider switching, tools, and research—without tampering with a proprietary app or bypassing subscription checks.
