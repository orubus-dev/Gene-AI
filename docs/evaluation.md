# Gene Evaluation

Gene releases should be evaluated independently of architecture tests.

Recommended evaluation categories:

- validation loss;
- perplexity;
- generation quality;
- instruction following;
- context retention;
- long-context retrieval;
- cache equivalence;
- context-boundary behavior;
- regression tests;
- model-family comparison.

Results should identify the exact checkpoint, tokenizer, evaluation
dataset, configuration, and generation parameters used.

Passing software tests proves implementation correctness. It does not
prove model intelligence or generation quality.
