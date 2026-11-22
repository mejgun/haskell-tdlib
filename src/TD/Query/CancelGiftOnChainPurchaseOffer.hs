module TD.Query.CancelGiftOnChainPurchaseOffer
  (CancelGiftOnChainPurchaseOffer(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Cancels an on-chain gift purchase offer sent by the current user; can be used only if getOption("can_use_ton_wallet"). A fine may be charged if the offer is canceled before it expires. Returns the transaction that must be sent from the TON wallet of the current user to cancel the offer. The offer is canceled only after the transaction is executed on the TON blockchain. Returns 'TD.Data.GiftOnChainPurchaseOfferTransaction.GiftOnChainPurchaseOfferTransaction'
data CancelGiftOnChainPurchaseOffer
  = CancelGiftOnChainPurchaseOffer
    { message_id :: Maybe Int -- ^ Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
    }
  deriving (Eq, Show)

instance I.ShortShow CancelGiftOnChainPurchaseOffer where
  shortShow
    CancelGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = "CancelGiftOnChainPurchaseOffer"
          ++ I.cc
          [ "message_id" `I.p` message_id_
          ]

instance AT.ToJSON CancelGiftOnChainPurchaseOffer where
  toJSON
    CancelGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = A.object
          [ "@type"      A..= AT.String "cancelGiftOnChainPurchaseOffer"
          , "message_id" A..= message_id_
          ]

