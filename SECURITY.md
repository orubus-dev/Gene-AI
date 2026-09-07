# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in Gene AI, do not publish exploit details publicly.

Report the issue privately to the Gene AI / Velocity Labs maintainers.

Include:

- affected component
- reproduction steps
- security impact
- relevant logs or traces
- suggested mitigation, if known

## Sensitive Data

Do not commit:

- API keys
- passwords
- private tokens
- authentication credentials
- private datasets
- user conversations
- personal information
- database files
- production logs
- model checkpoints
- private configuration

## Model Security

Model weights should be distributed separately from the source repository when appropriate.

Third-party model assets must retain their original licenses and should not be redistributed without permission.

## Tool Security

Tools and external execution capabilities must operate behind explicit permission boundaries.

Model-generated instructions must not automatically receive unrestricted operating-system access.

## Runtime Security

Production deployments should use:

- isolated credentials
- least-privilege permissions
- network restrictions
- resource limits
- request validation
- audit logging
- controlled tool execution

## Supply Chain

Dependencies should be pinned or constrained for production deployments and reviewed before release.

## Responsible Disclosure

Security reports will be investigated and fixes may be released through the project's normal release process.
