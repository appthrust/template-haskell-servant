# Haskell Servant API + PostgreSQL

AppThrust application template. The container listens on port 8080.

## Local Docker check

```bash
docker build -t template-haskell-servant:local .
docker run --rm -p 8080:8080 template-haskell-servant:local
```

The API returns a JSON status payload at `/` and `/healthz`.
