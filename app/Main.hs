{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeOperators #-}

module Main where

import Data.Aeson (ToJSON)
import Data.Maybe (isJust)
import Data.Text (Text)
import GHC.Generics (Generic)
import Network.Wai.Handler.Warp (run)
import Servant
import System.Environment (lookupEnv)
import Text.Read (readMaybe)

data Status = Status
  { service :: Text,
    databaseConfigured :: Bool
  }
  deriving (Generic)

instance ToJSON Status

type API =
  Get '[JSON] Status
    :<|> "healthz" :> Get '[JSON] Status

api :: Proxy API
api = Proxy

server :: IO (Server API)
server = do
  databaseURL <- lookupEnv "DATABASE_URL"
  let status = Status "haskell-servant" (isJust databaseURL)
  pure (pure status :<|> pure status)

main :: IO ()
main = do
  port <- maybe 8080 (maybe 8080 id . readMaybe) <$> lookupEnv "PORT"
  handlers <- server
  run port (serve api handlers)
