module TD.Data.TonWalletMessage
  (TonWalletMessage(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified Data.ByteString as BS
import qualified TD.Data.TonSmartContractInitialState as TonSmartContractInitialState

data TonWalletMessage
  = TonWalletMessage -- ^ Describes an internal message that must be sent from the TON wallet of the current user. The message must be signed and sent without any changes
    { destination_address :: Maybe T.Text                                                    -- ^ Address on the TON blockchain to which the message must be sent
    , gram_amount         :: Maybe Int                                                       -- ^ The amount that must be attached to the message, in the smallest units of TON Grams; already includes all the required amounts
    , send_mode           :: Maybe Int                                                       -- ^ Send mode of the message
    , body                :: Maybe BS.ByteString                                             -- ^ Body of the message
    , initial_state       :: Maybe TonSmartContractInitialState.TonSmartContractInitialState -- ^ Initial state of the smart contract that must be deployed with the message; may be null if none
    }
  deriving (Eq, Show)

instance I.ShortShow TonWalletMessage where
  shortShow TonWalletMessage
    { destination_address = destination_address_
    , gram_amount         = gram_amount_
    , send_mode           = send_mode_
    , body                = body_
    , initial_state       = initial_state_
    }
      = "TonWalletMessage"
        ++ I.cc
        [ "destination_address" `I.p` destination_address_
        , "gram_amount"         `I.p` gram_amount_
        , "send_mode"           `I.p` send_mode_
        , "body"                `I.p` body_
        , "initial_state"       `I.p` initial_state_
        ]

instance AT.FromJSON TonWalletMessage where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "tonWalletMessage" -> parseTonWalletMessage v
      _                  -> mempty
    
    where
      parseTonWalletMessage :: A.Value -> AT.Parser TonWalletMessage
      parseTonWalletMessage = A.withObject "TonWalletMessage" $ \o -> do
        destination_address_ <- o A..:?                       "destination_address"
        gram_amount_         <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        send_mode_           <- o A..:?                       "send_mode"
        body_                <- fmap I.readBytes <$> o A..:?  "body"
        initial_state_       <- o A..:?                       "initial_state"
        pure $ TonWalletMessage
          { destination_address = destination_address_
          , gram_amount         = gram_amount_
          , send_mode           = send_mode_
          , body                = body_
          , initial_state       = initial_state_
          }
  parseJSON _ = mempty

