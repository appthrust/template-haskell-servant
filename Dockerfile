FROM haskell:9.8.4-slim AS build

WORKDIR /src

COPY template-haskell-servant.cabal ./
RUN cabal update && cabal build --only-dependencies

COPY app ./app
RUN cabal build exe:server \
  && cp "$(cabal list-bin exe:server)" /server

FROM haskell:9.8.4-slim

WORKDIR /app

COPY --from=build /server /server

ENV PORT=8080
EXPOSE 8080

CMD ["/server"]
