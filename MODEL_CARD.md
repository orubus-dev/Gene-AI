# Gene AI Model Card

## Model

Gene AI is a modular family of transformer-based language models developed by Velocity Labs.

## Models

- Gene-200M
- Gene-500M
- Gene-700M

## Architecture

The models use a transformer architecture with rotary positional embeddings, RMS normalization, local attention and KV caching.

## Context

Maximum architectural context:

**112,000 tokens**

Attention window:

**8,192 tokens**

## Intended Use

Gene is intended as a foundation for:

- conversational systems
- coding assistants
- agents
- knowledge systems
- multimodal applications
- developer infrastructure

## Limitations

Architectural capability does not guarantee model quality.

Actual model performance depends on:

- training data
- training compute
- optimization
- instruction tuning
- evaluation
- inference configuration

## Training Status

This repository represents the engineering and architectural foundation.

Production model weights must be evaluated independently before being described as production-ready.

## Safety

Applications deploying Gene should implement application-level safety controls, tool permissions, authentication, rate limiting and monitoring appropriate to their environment.

## License

See LICENSE.
