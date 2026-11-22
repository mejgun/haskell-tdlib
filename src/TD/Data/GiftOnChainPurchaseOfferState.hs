module TD.Data.GiftOnChainPurchaseOfferState
  (GiftOnChainPurchaseOfferState(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Describes state of an on-chain gift purchase offer
data GiftOnChainPurchaseOfferState
  = GiftOnChainPurchaseOfferStatePending -- ^ The offer is waiting for a response from the owner of the gift
  | GiftOnChainPurchaseOfferStateSettled -- ^ The offer was accepted and executed on the TON blockchain; the gift is being transferred to the buyer
  | GiftOnChainPurchaseOfferStateAccepted -- ^ The offer was accepted and the gift was transferred to the TON wallet of the buyer
  | GiftOnChainPurchaseOfferStateCanceling -- ^ The offer is being canceled and the buyer is being refunded
  | GiftOnChainPurchaseOfferStateDeclined -- ^ The offer was declined
    { refund_amount :: Maybe Int -- ^ The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
    }
  | GiftOnChainPurchaseOfferStateCanceled -- ^ The offer was canceled
    { refund_amount :: Maybe Int -- ^ The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
    , fine_amount   :: Maybe Int -- ^ The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
    }
  | GiftOnChainPurchaseOfferStateExpired -- ^ The offer has expired and the buyer was refunded
    { refund_amount :: Maybe Int -- ^ The amount returned to the buyer, in the smallest units of TON Grams; -1 if unknown
    }
  deriving (Eq, Show)

instance I.ShortShow GiftOnChainPurchaseOfferState where
  shortShow GiftOnChainPurchaseOfferStatePending
      = "GiftOnChainPurchaseOfferStatePending"
  shortShow GiftOnChainPurchaseOfferStateSettled
      = "GiftOnChainPurchaseOfferStateSettled"
  shortShow GiftOnChainPurchaseOfferStateAccepted
      = "GiftOnChainPurchaseOfferStateAccepted"
  shortShow GiftOnChainPurchaseOfferStateCanceling
      = "GiftOnChainPurchaseOfferStateCanceling"
  shortShow GiftOnChainPurchaseOfferStateDeclined
    { refund_amount = refund_amount_
    }
      = "GiftOnChainPurchaseOfferStateDeclined"
        ++ I.cc
        [ "refund_amount" `I.p` refund_amount_
        ]
  shortShow GiftOnChainPurchaseOfferStateCanceled
    { refund_amount = refund_amount_
    , fine_amount   = fine_amount_
    }
      = "GiftOnChainPurchaseOfferStateCanceled"
        ++ I.cc
        [ "refund_amount" `I.p` refund_amount_
        , "fine_amount"   `I.p` fine_amount_
        ]
  shortShow GiftOnChainPurchaseOfferStateExpired
    { refund_amount = refund_amount_
    }
      = "GiftOnChainPurchaseOfferStateExpired"
        ++ I.cc
        [ "refund_amount" `I.p` refund_amount_
        ]

instance AT.FromJSON GiftOnChainPurchaseOfferState where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "giftOnChainPurchaseOfferStatePending"   -> pure GiftOnChainPurchaseOfferStatePending
      "giftOnChainPurchaseOfferStateSettled"   -> pure GiftOnChainPurchaseOfferStateSettled
      "giftOnChainPurchaseOfferStateAccepted"  -> pure GiftOnChainPurchaseOfferStateAccepted
      "giftOnChainPurchaseOfferStateCanceling" -> pure GiftOnChainPurchaseOfferStateCanceling
      "giftOnChainPurchaseOfferStateDeclined"  -> parseGiftOnChainPurchaseOfferStateDeclined v
      "giftOnChainPurchaseOfferStateCanceled"  -> parseGiftOnChainPurchaseOfferStateCanceled v
      "giftOnChainPurchaseOfferStateExpired"   -> parseGiftOnChainPurchaseOfferStateExpired v
      _                                        -> mempty
    
    where
      parseGiftOnChainPurchaseOfferStateDeclined :: A.Value -> AT.Parser GiftOnChainPurchaseOfferState
      parseGiftOnChainPurchaseOfferStateDeclined = A.withObject "GiftOnChainPurchaseOfferStateDeclined" $ \o -> do
        refund_amount_ <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        pure $ GiftOnChainPurchaseOfferStateDeclined
          { refund_amount = refund_amount_
          }
      parseGiftOnChainPurchaseOfferStateCanceled :: A.Value -> AT.Parser GiftOnChainPurchaseOfferState
      parseGiftOnChainPurchaseOfferStateCanceled = A.withObject "GiftOnChainPurchaseOfferStateCanceled" $ \o -> do
        refund_amount_ <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        fine_amount_   <- fmap I.readInt64 <$> o A..:?  "fine_amount"
        pure $ GiftOnChainPurchaseOfferStateCanceled
          { refund_amount = refund_amount_
          , fine_amount   = fine_amount_
          }
      parseGiftOnChainPurchaseOfferStateExpired :: A.Value -> AT.Parser GiftOnChainPurchaseOfferState
      parseGiftOnChainPurchaseOfferStateExpired = A.withObject "GiftOnChainPurchaseOfferStateExpired" $ \o -> do
        refund_amount_ <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        pure $ GiftOnChainPurchaseOfferStateExpired
          { refund_amount = refund_amount_
          }
  parseJSON _ = mempty

