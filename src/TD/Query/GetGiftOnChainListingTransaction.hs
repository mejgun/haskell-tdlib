module TD.Query.GetGiftOnChainListingTransaction
  (GetGiftOnChainListingTransaction(..)
  , defaultGetGiftOnChainListingTransaction
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns a transaction that must be sent from the TON wallet of the current user to put an upgraded gift for which upgradedGift.uses_on_chain_resale is true up for sale, or to change the price of a gift for which giftResaleParameters.is_fixed_on_chain and giftResaleParameters.can_be_managed are true; can be used only if getOption("can_use_ton_wallet"). The type of the sale is chosen by the server. The gift is put up for sale only after the transaction is executed on the TON blockchain and the sale smart contract confirms that it has received the gift. The price of the gift minus the fee specified in upgradedGift.fee_basis_points will be received by the TON wallet of the current user when the gift is sold. If giftResaleParameters.is_fixed_on_chain is false, then the current sale must be canceled first using getGiftOnChainDelistingTransaction to change the price of the gift. Returns 'TD.Data.GiftOnChainSaleTransaction.GiftOnChainSaleTransaction'
data GetGiftOnChainListingTransaction
  = GetGiftOnChainListingTransaction
    { gift_name   :: Maybe T.Text -- ^ Name of the upgraded gift
    , gram_amount :: Maybe Int    -- ^ The price of the gift that the buyer will pay, in the smallest units of TON Grams. The price in 1/100 of a Gram must be in the range getOption("gift_resale_gram_cent_count_min")-getOption("gift_resale_gram_cent_count_max")
    }
  deriving (Eq, Show)

instance I.ShortShow GetGiftOnChainListingTransaction where
  shortShow
    GetGiftOnChainListingTransaction
      { gift_name   = gift_name_
      , gram_amount = gram_amount_
      }
        = "GetGiftOnChainListingTransaction"
          ++ I.cc
          [ "gift_name"   `I.p` gift_name_
          , "gram_amount" `I.p` gram_amount_
          ]

instance AT.ToJSON GetGiftOnChainListingTransaction where
  toJSON
    GetGiftOnChainListingTransaction
      { gift_name   = gift_name_
      , gram_amount = gram_amount_
      }
        = A.object
          [ "@type"       A..= AT.String "getGiftOnChainListingTransaction"
          , "gift_name"   A..= gift_name_
          , "gram_amount" A..= fmap I.writeInt64  gram_amount_
          ]

defaultGetGiftOnChainListingTransaction :: GetGiftOnChainListingTransaction
defaultGetGiftOnChainListingTransaction =
  GetGiftOnChainListingTransaction
    { gift_name   = Nothing
    , gram_amount = Nothing
    }

