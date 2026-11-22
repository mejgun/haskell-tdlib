module TD.Query.AcceptGiftOnChainPurchaseOffer
  (AcceptGiftOnChainPurchaseOffer(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Accepts an on-chain gift purchase offer received by the current user; can be used only if getOption("can_use_ton_wallet"). The gift must not be listed for sale. Other offers for the gift will be canceled after the gift is sold. Returns the transaction that must be sent from the TON wallet of the current user to accept the offer. The offer is accepted only after the transaction is executed on the TON blockchain and the gift is transferred to the buyer. Returns 'TD.Data.GiftOnChainPurchaseOfferTransaction.GiftOnChainPurchaseOfferTransaction'
data AcceptGiftOnChainPurchaseOffer
  = AcceptGiftOnChainPurchaseOffer
    { message_id :: Maybe Int -- ^ Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
    }
  deriving (Eq, Show)

instance I.ShortShow AcceptGiftOnChainPurchaseOffer where
  shortShow
    AcceptGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = "AcceptGiftOnChainPurchaseOffer"
          ++ I.cc
          [ "message_id" `I.p` message_id_
          ]

instance AT.ToJSON AcceptGiftOnChainPurchaseOffer where
  toJSON
    AcceptGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = A.object
          [ "@type"      A..= AT.String "acceptGiftOnChainPurchaseOffer"
          , "message_id" A..= message_id_
          ]

