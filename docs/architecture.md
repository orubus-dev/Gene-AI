# Gene Architecture

## Overview

Gene is a modular AI system composed of several layers rather than a single neural network.

```text
                    ┌──────────────────────┐
                    │      Gene API        │
                    └──────────┬───────────┘
                               │
                    ┌──────────▼───────────┐
                    │   Runtime / Control  │
                    └──────────┬───────────┘
                               │
             ┌─────────────────┼─────────────────┐
             │                 │                 │
       ┌─────▼─────┐     ┌────▼─────┐     ┌────▼─────┐
       │ Planning  │     │  Memory   │     │  Skills  │
       └─────┬─────┘     └────┬─────┘     └────┬─────┘
             │                │                 │
             └────────────────┼─────────────────┘
                              │
                    ┌─────────▼─────────┐
                    │ Capability Router │
                    └─────────┬─────────┘
                              │
          ┌───────────────────┼────────────────────┐
          │                   │                    │
    ┌─────▼─────┐       ┌─────▼─────┐       ┌─────▼─────┐
    │ Language  │       │ Multimodal│       │   Tools   │
    │  Models   │       │  Runtime  │       │ / Agents  │
    └─────┬─────┘       └───────────┘       └───────────┘
          │
    ┌─────┼───────────────┐
    │     │               │
  200M  500M            700M
Core Model

The Gene language models use a transformer architecture with:

tied token embeddings
RMS normalization
rotary positional embeddings
local/sliding attention
key/value caching
configurable model dimensions
112K logical context
8K attention window
Model Family

Gene-200M, Gene-500M and Gene-700M use a shared architecture with different capacity levels.

The models are complementary deployment targets rather than three unrelated architectures.

Modular Execution

A request does not necessarily require every subsystem.

For example:

"Hi"
   ↓
Runtime
   ↓
Language pathway
   ↓
Gene model

A more complex request:

"Create Phase 1 of AetherNet"
   ↓
Runtime
   ↓
Planner
   ↓
Knowledge / Memory
   ↓
Skills
   ↓
Tools
   ↓
Language model
   ↓
Structured result

The objective is to allocate compute according to task complexity.

Multimodal Layer

Gene provides interfaces for:

speech recognition
speech synthesis
vision
multimodal projection

Third-party model weights are not bundled with the source distribution.

Memory

Memory is treated as an external system around the neural model.

This distinction is important:

Neural weights ≠ persistent user memory

The model provides learned statistical capability while runtime systems can provide persistent state.

Planning

Planning separates task decomposition from direct token generation.

The planner can construct, execute and revise multi-step operations.

Tools

Tools provide controlled interfaces to external capabilities.

Tool execution should remain permissioned and isolated from unrestricted model output.

Training Architecture

Training infrastructure supports:

model configuration
dataset normalization
dataset packing
mixture scheduling
training windows
long-context windows
checkpoint management
production training orchestration

Training datasets and generated artifacts remain outside the public source release.

Long Context

Gene's 112K context is implemented using bounded local attention.

Logical context
0 ─────────────────────────────────────────── 112K

Attention
       ┌──────── 8K ────────┐
       │                    │
───────██████████████████████────────────────

This reduces the attention interaction range while allowing information to propagate through sequential processing and model layers.

Deployment

A production deployment can host multiple Gene model sizes and capability modules.

The runtime can select an appropriate pathway based on:

request type
required capability
latency requirements
available hardware
model availability
context requirements

This is the foundation for Gene's modular compute strategy.

Important Distinction

The combined parameter count of multiple models is not literally equivalent to one model with the same parameter count.

For example:

200M + 500M + 700M

does not automatically behave like:

1.4B single transformer

A modular system can nevertheless provide a broader capability surface because different components specialize in different functions.

That distinction is fundamental to Gene's architecture.
