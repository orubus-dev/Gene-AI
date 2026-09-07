# Training

Gene separates training infrastructure from model source code and datasets.

## Pipeline

The training architecture contains components for:

1. dataset normalization
2. filtering
3. deduplication
4. packing
5. mixture scheduling
6. training-window construction
7. model training
8. checkpoint management
9. validation
10. production run management

## Long Context

The long-context training contract supports 112,000-token sequences through bounded training windows.

## Checkpoints

Production checkpoints should be stored outside the Git source repository.

Recommended storage:

```text
model registry
      │
      ├── Gene-200M
      ├── Gene-500M
      └── Gene-700M
Training Data

Training datasets are not included in this source distribution.

Dataset licenses and provenance must be reviewed independently before any training run or public model release.

Production Training

A production-trained Gene model requires:

large-scale training compute
validated training data
reproducible training configuration
checkpoint management
evaluation
safety testing
inference validation
release artifacts
