module TD.Data.TonWalletStakingTransaction
  (TonWalletStakingTransaction(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified Data.ByteString as BS

data TonWalletStakingTransaction
  = TonWalletStakingTransaction -- ^ Describes a staking transaction that must be sent from the TON wallet of the current user. The transaction must be signed with the default send mode for regular transfers and sent using sendTonWalletTransaction
    { destination_address :: Maybe T.Text        -- ^ Address on the TON blockchain to which the message must be sent
    , gram_amount         :: Maybe Int           -- ^ The amount that must be attached to the message, in the smallest units of TON Grams; must be used without any changes
    , body                :: Maybe BS.ByteString -- ^ Body of the message
    }
  deriving (Eq, Show)

instance I.ShortShow TonWalletStakingTransaction where
  shortShow TonWalletStakingTransaction
    { destination_address = destination_address_
    , gram_amount         = gram_amount_
    , body                = body_
    }
      = "TonWalletStakingTransaction"
        ++ I.cc
        [ "destination_address" `I.p` destination_address_
        , "gram_amount"         `I.p` gram_amount_
        , "body"                `I.p` body_
        ]

instance AT.FromJSON TonWalletStakingTransaction where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "tonWalletStakingTransaction" -> parseTonWalletStakingTransaction v
      _                             -> mempty
    
    where
      parseTonWalletStakingTransaction :: A.Value -> AT.Parser TonWalletStakingTransaction
      parseTonWalletStakingTransaction = A.withObject "TonWalletStakingTransaction" $ \o -> do
        destination_address_ <- o A..:?                       "destination_address"
        gram_amount_         <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        body_                <- fmap I.readBytes <$> o A..:?  "body"
        pure $ TonWalletStakingTransaction
          { destination_address = destination_address_
          , gram_amount         = gram_amount_
          , body                = body_
          }
  parseJSON _ = mempty

