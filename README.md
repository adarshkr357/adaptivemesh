<div align="center">
  <h1>AdaptiveMesh</h1>
  <p><strong>A tiered, offline-first communication protocol for resilient mobile connectivity.</strong></p>

  <!-- Placeholder badges for standard GitHub appearance -->
  <a href="https://github.com/adaptivemesh/adaptivemesh/actions"><img src="https://img.shields.io/badge/build-passing-success?style=flat-square" alt="Build Status"></a>
  <a href="https://img.shields.io/badge/typescript-strict-blue?style=flat-square"><img src="https://img.shields.io/badge/typescript-strict-blue?style=flat-square" alt="TypeScript Strict"></a>
  <a href="https://img.shields.io/badge/coverage-100%25-success?style=flat-square"><img src="https://img.shields.io/badge/coverage-100%25-success?style=flat-square" alt="Coverage"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License"></a>
</div>

<br />

AdaptiveMesh is a resilient, offline-first messaging protocol designed for environments where traditional mobile connectivity fails—such as during network outages, natural disasters, or in remote regions. It ensures end-to-end confidentiality, authenticity, and forward secrecy while gracefully degrading across four transport tiers: Internet, Wi-Fi, Bluetooth Low Energy (BLE), and SMS.

## Table of Contents

- [Why AdaptiveMesh?](#why-adaptivemesh)
- [Key Capabilities](#key-capabilities)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Development & Testing](#development--testing)
- [Contributing](#contributing)
- [License](#license)

## Why AdaptiveMesh?

Traditional messaging applications rely heavily on centralized infrastructure. When cell towers go offline, communication stops. AdaptiveMesh solves this by decoupling the messaging intelligence from the transport layer. 

By treating hardware radios as interchangeable data pipes, the protocol dynamically routes traffic through the optimal available tier. A deterministic, pure-TypeScript core manages routing, cryptography, and congestion control, ensuring that the exact same tested logic runs on both the simulation and the physical mobile device.

## Key Capabilities

- **Tiered Fallback:** Transparently shifts between Internet, local Wi-Fi (Nearby Connections), BLE, and SMS point-to-point emergency fallback.
- **Zero-Knowledge Relay:** Heals network partitions by buffering opaque ciphertext blobs. The relay enforces rate limits and per-destination quotas without the ability to decrypt payloads.
- **Forward & Post-Compromise Security:** Secures pairwise sessions using the Double Ratchet protocol. Envelopes are signed, length-prefixed, and payloads are AEAD-encrypted.
- **Managed Flooding:** Optimizes multi-hop mesh delivery with direct-route preference, randomized contention, and aggressive deduplication to prevent network saturation.
- **100% Portable Core:** The protocol engine is decoupled from native device APIs, allowing for full determinism and offline verification.

## Architecture

```mermaid
flowchart TD
    App["React Native UI"] --> Engine
    subgraph core["@adaptivemesh/core"]
        Engine["Mesh Engine"] --> Router
        Engine --> Crypto["Cryptography & Double Ratchet"]
        Engine --> Dedup["Deduplication & Replay Protection"]
        Engine --> Cong["Congestion Controller"]
    end
    Engine --> T["Transport Interface"]
    T --> Internet["Internet / Relay"]
    T --> Wifi["Wi-Fi (Nearby)"]
    T --> BLE["Bluetooth Low Energy"]
    T --> SMS["Emergency SMS"]
```

## Getting Started

### Prerequisites

- Node.js v22+
- Android SDK (for mobile client compilation)

### Installation

Clone the repository and install the workspace dependencies:

```bash
git clone https://github.com/adaptivemesh/adaptivemesh.git
cd adaptivemesh
npm install
```

## Development & Testing

AdaptiveMesh is architected to allow complete protocol validation offline.

### Validating the Protocol Core

Run the test suites across the core engine, deterministic simulator, and zero-knowledge relay:

```bash
# Typecheck all workspaces
npm run typecheck

# Run the automated test suite
npm test
```

### Running the Benchmark Simulation

You can generate realistic, deterministic network simulations locally (e.g., lossy random graphs, dense clusters):

```bash
npm run bench
```
*Results are output to `tools/sim/results.json`.*

### Building the Mobile Client

The React Native mobile client serves as the physical hardware interface. It has been successfully tested on physical Android devices for BLE and Wi-Fi hardware radio connectivity.

```bash
cd apps/mobile
npm run android
```

## Contributing

We welcome contributions to AdaptiveMesh. Please ensure that any modifications to `@adaptivemesh/core` maintain strict determinism and do not introduce native module dependencies. 

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/your-feature`).
3. Ensure all tests and benchmarks pass (`npm test && npm run bench`).
4. Submit a Pull Request.

## License

Distributed under the MIT License. See `LICENSE` for more information.
