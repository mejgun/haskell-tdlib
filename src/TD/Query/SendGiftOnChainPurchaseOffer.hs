module TD.Query.SendGiftOnChainPurchaseOffer
  (SendGiftOnChainPurchaseOffer(..)
  , defaultSendGiftOnChainPurchaseOffer
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Sends an on-chain offer to purchase an upgraded gift for TON Grams; can be used only if getOption("can_use_ton_wallet") and getOption("can_send_on_chain_gift_purchase_offers"). Returns the transaction that must be sent from the TON wallet of the current user to create the offer. The offer is created only after the transaction is executed on the TON blockchain. Returns 'TD.Data.GiftOnChainPurchaseOfferTransaction.GiftOnChainPurchaseOfferTransaction'
data SendGiftOnChainPurchaseOffer
  = SendGiftOnChainPurchaseOffer
    { gift_name   :: Maybe T.Text -- ^ Name of the upgraded gift
    , gram_amount :: Maybe Int    -- ^ The price offered for the gift, in the smallest units of TON Grams; must be at least upgradedGift.min_on_chain_purchase_offer_gram_amount
    , duration    :: Maybe Int    -- ^ Duration of the offer, in seconds; must be one of 21600, 43200, 86400, 129600, 172800, or 259200
    }
  deriving (Eq, Show)

instance I.ShortShow SendGiftOnChainPurchaseOffer where
  shortShow
    SendGiftOnChainPurchaseOffer
      { gift_name   = gift_name_
      , gram_amount = gram_amount_
      , duration    = duration_
      }
        = "SendGiftOnChainPurchaseOffer"
          ++ I.cc
          [ "gift_name"   `I.p` gift_name_
          , "gram_amount" `I.p` gram_amount_
          , "duration"    `I.p` duration_
          ]

instance AT.ToJSON SendGiftOnChainPurchaseOffer where
  toJSON
    SendGiftOnChainPurchaseOffer
      { gift_name   = gift_name_
      , gram_amount = gram_amount_
      , duration    = duration_
      }
        = A.object
          [ "@type"       A..= AT.String "sendGiftOnChainPurchaseOffer"
          , "gift_name"   A..= gift_name_
          , "gram_amount" A..= fmap I.writeInt64  gram_amount_
          , "duration"    A..= duration_
          ]

defaultSendGiftOnChainPurchaseOffer :: SendGiftOnChainPurchaseOffer
defaultSendGiftOnChainPurchaseOffer =
  SendGiftOnChainPurchaseOffer
    { gift_name   = Nothing
    , gram_amount = Nothing
    , duration    = Nothing
    }

