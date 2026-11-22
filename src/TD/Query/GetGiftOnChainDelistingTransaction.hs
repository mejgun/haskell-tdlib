module TD.Query.GetGiftOnChainDelistingTransaction
  (GetGiftOnChainDelistingTransaction(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns a transaction that must be sent from the TON wallet of the current user to cancel the on-chain sale of an upgraded gift for which giftResaleParameters.can_be_managed is true; can be used only if getOption("can_use_ton_wallet"). The sale is canceled only after the transaction is executed on the TON blockchain. Then, the gift will be in the TON wallet of the current user. Returns 'TD.Data.GiftOnChainSaleTransaction.GiftOnChainSaleTransaction'
data GetGiftOnChainDelistingTransaction
  = GetGiftOnChainDelistingTransaction
    { gift_name :: Maybe T.Text -- ^ Name of the upgraded gift
    }
  deriving (Eq, Show)

instance I.ShortShow GetGiftOnChainDelistingTransaction where
  shortShow
    GetGiftOnChainDelistingTransaction
      { gift_name = gift_name_
      }
        = "GetGiftOnChainDelistingTransaction"
          ++ I.cc
          [ "gift_name" `I.p` gift_name_
          ]

instance AT.ToJSON GetGiftOnChainDelistingTransaction where
  toJSON
    GetGiftOnChainDelistingTransaction
      { gift_name = gift_name_
      }
        = A.object
          [ "@type"     A..= AT.String "getGiftOnChainDelistingTransaction"
          , "gift_name" A..= gift_name_
          ]

