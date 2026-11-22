module TD.Data.TonSmartContractInitialState
  (TonSmartContractInitialState(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.ByteString as BS

data TonSmartContractInitialState
  = TonSmartContractInitialState -- ^ Describes initial state of a smart contract on the TON blockchain
    { code  :: Maybe BS.ByteString -- ^ Code of the smart contract
    , _data :: Maybe BS.ByteString -- ^ Initial data of the smart contract
    }
  deriving (Eq, Show)

instance I.ShortShow TonSmartContractInitialState where
  shortShow TonSmartContractInitialState
    { code  = code_
    , _data = _data_
    }
      = "TonSmartContractInitialState"
        ++ I.cc
        [ "code"  `I.p` code_
        , "_data" `I.p` _data_
        ]

instance AT.FromJSON TonSmartContractInitialState where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "tonSmartContractInitialState" -> parseTonSmartContractInitialState v
      _                              -> mempty
    
    where
      parseTonSmartContractInitialState :: A.Value -> AT.Parser TonSmartContractInitialState
      parseTonSmartContractInitialState = A.withObject "TonSmartContractInitialState" $ \o -> do
        code_  <- fmap I.readBytes <$> o A..:?  "code"
        _data_ <- fmap I.readBytes <$> o A..:?  "data"
        pure $ TonSmartContractInitialState
          { code  = code_
          , _data = _data_
          }
  parseJSON _ = mempty

