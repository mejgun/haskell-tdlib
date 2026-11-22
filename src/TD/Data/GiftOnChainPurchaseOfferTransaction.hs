module TD.Data.GiftOnChainPurchaseOfferTransaction
  (GiftOnChainPurchaseOfferTransaction(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.TonWalletMessage as TonWalletMessage

data GiftOnChainPurchaseOfferTransaction
  = GiftOnChainPurchaseOfferTransaction -- ^ Contains information about a transaction that must be sent from the TON wallet of the current user to send, accept, or cancel an on-chain gift purchase offer. Use sendTonWalletTransaction with regular_transaction_data and gasless_transaction_data created from message and gasless_message respectively to send the transaction. Successful sending of the transaction doesn't mean that the operation was completed; the result of the operation must be checked in the corresponding messageUpgradedGiftOnChainPurchaseOffer message in the chat 777000
    { offer_address              :: Maybe T.Text                            -- ^ Address of the smart contract of the offer on the TON blockchain
    , expiration_date            :: Maybe Int                               -- ^ Point in time (Unix timestamp) when the offer will expire
    , message                    :: Maybe TonWalletMessage.TonWalletMessage -- ^ The message that must be sent for a regular transfer
    , gasless_message            :: Maybe TonWalletMessage.TonWalletMessage -- ^ The message that must be sent for a gasless transfer; may be null if gasless transfer isn't available
    , rent_budget_amount         :: Maybe Int                               -- ^ The amount included in the message for rent of the offer smart contract, in the smallest units of TON Grams; 0 if none
    , execution_allowance_amount :: Maybe Int                               -- ^ The amount included in the message for execution of the offer smart contract, in the smallest units of TON Grams; 0 if none
    , forward_amount             :: Maybe Int                               -- ^ The amount forwarded with the gift transfer on acceptance of the offer, in the smallest units of TON Grams; 0 if none
    , fine_amount                :: Maybe Int                               -- ^ The expected fine for cancellation of the offer, in the smallest units of TON Grams; 0 if none. The final fine will be known after the cancellation is executed on the TON blockchain
    }
  deriving (Eq, Show)

instance I.ShortShow GiftOnChainPurchaseOfferTransaction where
  shortShow GiftOnChainPurchaseOfferTransaction
    { offer_address              = offer_address_
    , expiration_date            = expiration_date_
    , message                    = message_
    , gasless_message            = gasless_message_
    , rent_budget_amount         = rent_budget_amount_
    , execution_allowance_amount = execution_allowance_amount_
    , forward_amount             = forward_amount_
    , fine_amount                = fine_amount_
    }
      = "GiftOnChainPurchaseOfferTransaction"
        ++ I.cc
        [ "offer_address"              `I.p` offer_address_
        , "expiration_date"            `I.p` expiration_date_
        , "message"                    `I.p` message_
        , "gasless_message"            `I.p` gasless_message_
        , "rent_budget_amount"         `I.p` rent_budget_amount_
        , "execution_allowance_amount" `I.p` execution_allowance_amount_
        , "forward_amount"             `I.p` forward_amount_
        , "fine_amount"                `I.p` fine_amount_
        ]

instance AT.FromJSON GiftOnChainPurchaseOfferTransaction where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "giftOnChainPurchaseOfferTransaction" -> parseGiftOnChainPurchaseOfferTransaction v
      _                                     -> mempty
    
    where
      parseGiftOnChainPurchaseOfferTransaction :: A.Value -> AT.Parser GiftOnChainPurchaseOfferTransaction
      parseGiftOnChainPurchaseOfferTransaction = A.withObject "GiftOnChainPurchaseOfferTransaction" $ \o -> do
        offer_address_              <- o A..:?                       "offer_address"
        expiration_date_            <- o A..:?                       "expiration_date"
        message_                    <- o A..:?                       "message"
        gasless_message_            <- o A..:?                       "gasless_message"
        rent_budget_amount_         <- fmap I.readInt64 <$> o A..:?  "rent_budget_amount"
        execution_allowance_amount_ <- fmap I.readInt64 <$> o A..:?  "execution_allowance_amount"
        forward_amount_             <- fmap I.readInt64 <$> o A..:?  "forward_amount"
        fine_amount_                <- fmap I.readInt64 <$> o A..:?  "fine_amount"
        pure $ GiftOnChainPurchaseOfferTransaction
          { offer_address              = offer_address_
          , expiration_date            = expiration_date_
          , message                    = message_
          , gasless_message            = gasless_message_
          , rent_budget_amount         = rent_budget_amount_
          , execution_allowance_amount = execution_allowance_amount_
          , forward_amount             = forward_amount_
          , fine_amount                = fine_amount_
          }
  parseJSON _ = mempty

