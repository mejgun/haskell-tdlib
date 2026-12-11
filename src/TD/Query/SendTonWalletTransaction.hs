module TD.Query.SendTonWalletTransaction
  (SendTonWalletTransaction(..)
  , defaultSendTonWalletTransaction
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.ByteString as BS

-- | Sends a transaction signed by the application from the TON wallet of the current user without adding a message about it to any chat; can be used only if getOption("can_use_ton_wallet"). Use the method to send transactions described by GiftOnChainSaleTransaction, giftOnChainPurchaseOfferTransaction, tonWalletStakingTransaction, and upgradedGiftDepositInfo objects. Returns 'TD.Data.TonWalletTransferResult.TonWalletTransferResult'
data SendTonWalletTransaction
  = SendTonWalletTransaction
    { regular_transaction_data :: Maybe BS.ByteString -- ^ Serialized signed data for a regular transaction
    , gasless_transaction_data :: Maybe BS.ByteString -- ^ Serialized signed data for a gasless transaction; pass an empty string to force a regular transaction
    }
  deriving (Eq, Show)

instance I.ShortShow SendTonWalletTransaction where
  shortShow
    SendTonWalletTransaction
      { regular_transaction_data = regular_transaction_data_
      , gasless_transaction_data = gasless_transaction_data_
      }
        = "SendTonWalletTransaction"
          ++ I.cc
          [ "regular_transaction_data" `I.p` regular_transaction_data_
          , "gasless_transaction_data" `I.p` gasless_transaction_data_
          ]

instance AT.ToJSON SendTonWalletTransaction where
  toJSON
    SendTonWalletTransaction
      { regular_transaction_data = regular_transaction_data_
      , gasless_transaction_data = gasless_transaction_data_
      }
        = A.object
          [ "@type"                    A..= AT.String "sendTonWalletTransaction"
          , "regular_transaction_data" A..= fmap I.writeBytes  regular_transaction_data_
          , "gasless_transaction_data" A..= fmap I.writeBytes  gasless_transaction_data_
          ]

defaultSendTonWalletTransaction :: SendTonWalletTransaction
defaultSendTonWalletTransaction =
  SendTonWalletTransaction
    { regular_transaction_data = Nothing
    , gasless_transaction_data = Nothing
    }

