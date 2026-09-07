# Long Context

Gene is architected around a logical context length of 112,000 tokens.

## Local Attention

The model uses an 8,192-token attention window.

This means the implementation does not construct dense all-to-all attention over the complete 112K context.

Instead, attention is bounded locally while the model processes the larger logical sequence.

## KV Cache

Autoregressive generation supports key/value caching.

The runtime maintains the bounded attention state required for efficient incremental decoding.

## Training Windows

Long-context training uses windows derived from the configured context length.

The training infrastructure defines:

- 112,000 token context
- 8,192 token chunks
- 1,024 token overlap
- 7,168 token stride

Overlap provides contextual continuity between adjacent windows.

## Boundary Handling

The runtime explicitly validates the 112K context boundary and rejects input beyond the configured maximum.

## Important Limitation

112K architectural support does not mean that an untrained or partially trained model will automatically understand 112K-token contexts effectively.

Long-context capability depends on both:

1. architecture
2. training

Both must be validated independently.
