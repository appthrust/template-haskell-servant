# Agent Guide

This repository is an AppThrust application template.

Keep the app runnable with:

```bash
docker build -t template-haskell-servant:local .
docker run --rm -p 8080:8080 template-haskell-servant:local
```

The service must listen on `PORT` when the environment variable is set, or port
8080 by default.
