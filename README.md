# Gene AI

Gene AI is a modular AI system being developed by Velocity Labs.

The idea behind Gene is simple: instead of forcing one model to handle every kind of request with the same amount of compute, Gene can combine different models, memory, planning, knowledge, tools and other capabilities depending on what the request actually needs.

Gene currently has three main model sizes:

| Model | Parameters | Context |
|---|---:|---:|
| Gene-200M | 195,551,712 | 112K |
| Gene-500M | 503,374,848 | 112K |
| Gene-700M | 697,368,320 | 112K |

This repository contains the architecture and engineering foundation. It does not contain the final production-trained Gene weights.

## Why 112K context but 8K attention?

This is probably the most important thing to understand about Gene's current long-context design.

Gene has a **112,000 token context limit**, but its local attention window is currently **8,192 tokens**.

These are not the same thing.

The context window is how much information Gene can keep inside the current sequence.

The attention window is how much of that sequence a layer directly works with at one time.

Running full attention across the entire 112K tokens would be extremely expensive in memory and compute. On the hardware available for development, making every layer attend directly to the entire 112K sequence would not be practical.

So Gene uses a smaller attention window.

That does not mean the other 100K+ tokens are simply ignored.

The context can be processed in sections and information can move through those sections as the model continues through its layers and cached states.

Think of it more like this:

112K total context

    [ 8K ][ 8K ][ 8K ][ 8K ][ 8K ] ... [ 8K ]

The model does not need to perform one enormous attention operation over the entire 112K sequence.

Instead, it works through bounded regions while the larger context is maintained.

This is one of the main reasons Gene can have a large context limit without requiring the hardware that full 112K attention would demand.

## Could Gene use the full 112K for attention?

Yes, in principle, but that would require a different compute and memory budget.

The 8K value is an engineering limit for the attention operation, not a statement that Gene can only understand 8K tokens.

With substantially more capable hardware, more memory, and the right training setup, the attention window could be increased.

For example, it could potentially move from:

8K attention

to:

16K
32K
64K
112K+

depending on the architecture and hardware.

The tradeoff is that attention becomes considerably more expensive as the window grows.

## Could the context limit go beyond 112K?

Yes.

112K is the current target for the architecture, not a theoretical maximum.

With enough hardware and the necessary changes to the positional encoding, training pipeline, inference system and evaluation process, Gene could be extended to 122K or considerably beyond that.

The important thing is that increasing the number in a config file is not enough.

The whole system has to support the new limit.

See [`docs/long-context.md`](docs/long-context.md) for more information about the long-context implementation and what would need to change when increasing the limit.

## Why build it this way?

Hardware is one of the biggest constraints when developing large AI systems.

A design that requires enormous hardware just to run a basic experiment is difficult to iterate on.

Gene is being designed so that the architecture can scale as the available compute scales.

The current implementation therefore focuses on making the most of limited hardware while keeping the architecture open to larger context and larger models later.

The goal is not to say that 8K is the final attention limit.

It is to build the system in a way where increasing that limit later is possible.

## Modular models

Gene is not intended to be just one transformer.

The wider system can combine:

- Language models
- Planning
- Memory
- Knowledge
- Retrieval
- Tools
- Coding capabilities
- Vision
- Speech
- Multimodal processing
- Specialized skills
- Runtime orchestration

A simple request should not need the maximum amount of computation.

For example:

    User: "Hey"

    Router
       |
       v
    Lightweight pathway
       |
       v
    Response

A much more complicated request could use several parts of the system:

    User request
         |
         v
       Router
         |
         +---- Language model
         |
         +---- Planner
         |
         +---- Memory
         |
         +---- Knowledge
         |
         +---- Tools
         |
         +---- Specialized capability
         |
         v
      Final response

This is the direction Gene is being built toward.

## Model sizes

Gene currently has three core transformer configurations.

### Gene-200M

195,551,712 parameters.

This is the smallest model in the current family and is intended for lightweight workloads and situations where using a larger model would be unnecessary.

### Gene-500M

503,374,848 parameters.

This provides more capacity while keeping the same general architecture and long-context design.

### Gene-700M

697,368,320 parameters.

This is currently the largest model in the Gene family.

The parameter counts of the three models add up to roughly 1.4B, but that does not mean Gene is equivalent to a single dense 1.4B parameter model.

They are separate models that can be used as different parts of a larger system.

## Long context

The current architecture supports:

- 112,000 token maximum context
- 8,192 token local attention
- Dynamic RoPE
- KV caching
- Long-context training windows
- Cached generation
- Context boundary validation

The 112K limit is the logical context supported by the current architecture.

The 8K attention window exists to keep the attention computation manageable.

## Training

This repository contains the training infrastructure and configuration needed to develop the models.

The actual production training run is a separate stage.

Training a model and building the software that defines the model are two different things.

This repository should therefore not be interpreted as containing finished production-trained Gene weights.

Training data and private training artifacts are intentionally not included in the public repository.

## What is in this repository?

The public repository contains the parts of Gene that are useful for understanding and developing the system:

- Model architecture
- Model configurations
- Inference code
- Long-context implementation
- Training infrastructure
- Runtime components
- Documentation
- Evaluation and validation infrastructure

Private datasets, model weights, runtime databases and other local development artifacts are kept out of the public repository.

## Use cases

Gene is being designed for things such as:

- Conversational AI
- Coding assistants
- Research assistants
- AI agents
- Knowledge systems
- Education
- Long-document processing
- Productivity tools
- Multimodal assistants
- Developer tools
- Distributed AI systems

## Current status

Gene is currently an architecture release.

The system is being developed toward production use, but the final trained Gene models are not being represented as finished production models simply because their architectures exist.

There is still a difference between:

**building the model architecture**

and

**training the model to production quality.**

This repository focuses on the first part and provides the foundation for the second.

## Documentation

- [Architecture](docs/architecture.md)
- [Models](docs/models.md)
- [Inference](docs/inference.md)
- [Long Context](docs/long-context.md)
- [Training](docs/training.md)
- [Evaluation](docs/evaluation.md)
- [Use Cases](docs/use-cases.md)
- [Model Card](MODEL_CARD.md)
- [Security](SECURITY.md)
- [Contributing](CONTRIBUTING.md)

## Want to increase the context limit?

Start with [`docs/long-context.md`](docs/long-context.md).

If you are working with larger hardware and want to experiment with a higher context or attention limit, the relevant configuration, positional encoding, training windows, inference checks, cache behavior and tests all need to be considered together.

Do not just change `112000` to another number and assume everything else will work.

## Support the project

If you like what we are building, give the repository a star.

It helps other people discover Gene and lets us know that there is interest in the project.

You can also watch the repository if you want to follow future development.

## Contributing

Contributions, ideas and technical discussion are welcome.

See [`CONTRIBUTING.md`](CONTRIBUTING.md) before submitting changes.

## License

Gene AI is released under the license included in this repository.

Copyright © 2026 Velocity Labs.
