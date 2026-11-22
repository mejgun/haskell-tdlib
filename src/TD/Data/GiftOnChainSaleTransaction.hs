module TD.Data.GiftOnChainSaleTransaction
  (GiftOnChainSaleTransaction(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified Data.ByteString as BS
import qualified TD.Data.TonWalletMessage as TonWalletMessage

-- | Describes a transaction that must be sent from the TON wallet of the current user to buy an upgraded gift on-chain, put it up for sale, change its price, or cancel its sale
data GiftOnChainSaleTransaction
  = GiftOnChainSaleTransactionFragment -- ^ The transaction for a gift sold on-chain on Fragment. The transaction consists of one message, which must be sent to nft_address with gram_amount attached and with payload as the message body. Use sendTonWalletTransaction to send the transaction
    { nft_address                   :: Maybe T.Text        -- ^ Address on the TON blockchain to which the transaction must be sent
    , payload                       :: Maybe BS.ByteString -- ^ Body of the transaction message; may be empty
    , gram_amount                   :: Maybe Int           -- ^ The amount that must be sent with the transaction, in the smallest units of TON Grams
    , is_gasless_transfer_available :: Maybe Bool          -- ^ True, if the transaction can be sent as a gasless transfer
    }
  | GiftOnChainSaleTransactionFixedPrice -- ^ The transaction for a gift sold on-chain using a fixed-price sale contract. All messages must be signed and sent in one transfer in the specified order. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from messages and gasless_messages respectively to send the transaction
    { sale_address     :: Maybe T.Text                              -- ^ Address of the sale smart contract on the TON blockchain
    , messages         :: Maybe [TonWalletMessage.TonWalletMessage] -- ^ The messages that must be sent for a regular transfer
    , gasless_messages :: Maybe [TonWalletMessage.TonWalletMessage] -- ^ The messages that must be sent for a gasless transfer instead of messages; empty if gasless transfer isn't available
    }
  deriving (Eq, Show)

instance I.ShortShow GiftOnChainSaleTransaction where
  shortShow GiftOnChainSaleTransactionFragment
    { nft_address                   = nft_address_
    , payload                       = payload_
    , gram_amount                   = gram_amount_
    , is_gasless_transfer_available = is_gasless_transfer_available_
    }
      = "GiftOnChainSaleTransactionFragment"
        ++ I.cc
        [ "nft_address"                   `I.p` nft_address_
        , "payload"                       `I.p` payload_
        , "gram_amount"                   `I.p` gram_amount_
        , "is_gasless_transfer_available" `I.p` is_gasless_transfer_available_
        ]
  shortShow GiftOnChainSaleTransactionFixedPrice
    { sale_address     = sale_address_
    , messages         = messages_
    , gasless_messages = gasless_messages_
    }
      = "GiftOnChainSaleTransactionFixedPrice"
        ++ I.cc
        [ "sale_address"     `I.p` sale_address_
        , "messages"         `I.p` messages_
        , "gasless_messages" `I.p` gasless_messages_
        ]

instance AT.FromJSON GiftOnChainSaleTransaction where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "giftOnChainSaleTransactionFragment"   -> parseGiftOnChainSaleTransactionFragment v
      "giftOnChainSaleTransactionFixedPrice" -> parseGiftOnChainSaleTransactionFixedPrice v
      _                                      -> mempty
    
    where
      parseGiftOnChainSaleTransactionFragment :: A.Value -> AT.Parser GiftOnChainSaleTransaction
      parseGiftOnChainSaleTransactionFragment = A.withObject "GiftOnChainSaleTransactionFragment" $ \o -> do
        nft_address_                   <- o A..:?                       "nft_address"
        payload_                       <- fmap I.readBytes <$> o A..:?  "payload"
        gram_amount_                   <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        is_gasless_transfer_available_ <- o A..:?                       "is_gasless_transfer_available"
        pure $ GiftOnChainSaleTransactionFragment
          { nft_address                   = nft_address_
          , payload                       = payload_
          , gram_amount                   = gram_amount_
          , is_gasless_transfer_available = is_gasless_transfer_available_
          }
      parseGiftOnChainSaleTransactionFixedPrice :: A.Value -> AT.Parser GiftOnChainSaleTransaction
      parseGiftOnChainSaleTransactionFixedPrice = A.withObject "GiftOnChainSaleTransactionFixedPrice" $ \o -> do
        sale_address_     <- o A..:?  "sale_address"
        messages_         <- o A..:?  "messages"
        gasless_messages_ <- o A..:?  "gasless_messages"
        pure $ GiftOnChainSaleTransactionFixedPrice
          { sale_address     = sale_address_
          , messages         = messages_
          , gasless_messages = gasless_messages_
          }
  parseJSON _ = mempty

