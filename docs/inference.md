# Inference

Gene inference consists of:

```text
Request
   ↓
Conversation formatting
   ↓
Tokenization
   ↓
Context validation
   ↓
Model selection
   ↓
Prefill
   ↓
KV-cache decoding
   ↓
Detokenization
   ↓
Response
Model Selection

The runtime can select a model from the Gene model registry.

Available architectural configurations:

gene-200m
gene-500m
gene-700m
Generation

Generation supports:

maximum new tokens
temperature
top-k sampling
greedy decoding
cached autoregressive decoding
Context

The runtime validates the total context against the configured maximum.

The model's logical maximum is:

112,000 tokens
Production Deployment

Production deployments should:

preload models where latency permits
monitor memory usage
enforce request limits
isolate model workers
implement timeout handling
monitor cache lifecycle
record structured inference metrics
