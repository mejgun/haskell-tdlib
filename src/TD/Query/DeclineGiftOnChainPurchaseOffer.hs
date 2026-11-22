module TD.Query.DeclineGiftOnChainPurchaseOffer
  (DeclineGiftOnChainPurchaseOffer(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Declines an on-chain gift purchase offer received by the current user. The offer is declined and the buyer is refunded only after the offer is canceled on the TON blockchain. Returns 'TD.Data.Ok.Ok'
data DeclineGiftOnChainPurchaseOffer
  = DeclineGiftOnChainPurchaseOffer
    { message_id :: Maybe Int -- ^ Identifier of the message messageUpgradedGiftOnChainPurchaseOffer with the offer in the chat 777000
    }
  deriving (Eq, Show)

instance I.ShortShow DeclineGiftOnChainPurchaseOffer where
  shortShow
    DeclineGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = "DeclineGiftOnChainPurchaseOffer"
          ++ I.cc
          [ "message_id" `I.p` message_id_
          ]

instance AT.ToJSON DeclineGiftOnChainPurchaseOffer where
  toJSON
    DeclineGiftOnChainPurchaseOffer
      { message_id = message_id_
      }
        = A.object
          [ "@type"      A..= AT.String "declineGiftOnChainPurchaseOffer"
          , "message_id" A..= message_id_
          ]

