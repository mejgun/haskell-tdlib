module TD.Query.GetGiftOnChainPurchaseTransaction
  (GetGiftOnChainPurchaseTransaction(..)
  , defaultGetGiftOnChainPurchaseTransaction
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.FormattedText as FormattedText

-- | Returns a transaction that must be sent from the TON wallet of the current user to buy an upgraded gift for which upgradedGift.uses_on_chain_resale is true; can be used only if getOption("can_use_ton_wallet"). Gifts for which giftResaleParameters.is_fixed_on_chain is true can be bought only if getOption("can_buy_on_chain_fixed_price_gifts") is true, and other gifts can be bought only if getOption("can_buy_on_chain_gifts") is true. The type of the returned transaction depends on the type of the sale. The gift will be received by the new owner after the transaction is executed on the TON blockchain. If the gift is bought for the current user, then it will be received by the TON wallet of the current user, and will be shown on the user's profile page if it is still in the wallet. Returns 'TD.Data.GiftOnChainSaleTransaction.GiftOnChainSaleTransaction'
data GetGiftOnChainPurchaseTransaction
  = GetGiftOnChainPurchaseTransaction
    { gift_name   :: Maybe T.Text                      -- ^ Name of the upgraded gift
    , owner_id    :: Maybe MessageSender.MessageSender -- ^ Identifier of the user or the channel chat that will receive the gift; must be the current user if giftResaleParameters.is_fixed_on_chain is false
    , gram_amount :: Maybe Int                         -- ^ The price of the gift, in the smallest units of TON Grams; must be equal to giftResaleParameters.gram_amount. The request fails with the error "STARGIFT_ONCHAIN_PRICE_CHANGED" if the price has changed. The amount that will be paid can be greater than the price because of blockchain fees
    , text        :: Maybe FormattedText.FormattedText -- ^ Text to show along with the gift; 0-getOption("gift_text_length_max") characters. Only Bold, Italic, Underline, Strikethrough, Spoiler, CustomEmoji, and DateTime entities are allowed. Must be empty if the receiver enabled paid messages and the price of the gift is less than the price of a paid message to the user
    , is_private  :: Maybe Bool                        -- ^ Pass true to show the gift text and sender only to the gift receiver; otherwise, everyone will be able to see them
    }
  deriving (Eq, Show)

instance I.ShortShow GetGiftOnChainPurchaseTransaction where
  shortShow
    GetGiftOnChainPurchaseTransaction
      { gift_name   = gift_name_
      , owner_id    = owner_id_
      , gram_amount = gram_amount_
      , text        = text_
      , is_private  = is_private_
      }
        = "GetGiftOnChainPurchaseTransaction"
          ++ I.cc
          [ "gift_name"   `I.p` gift_name_
          , "owner_id"    `I.p` owner_id_
          , "gram_amount" `I.p` gram_amount_
          , "text"        `I.p` text_
          , "is_private"  `I.p` is_private_
          ]

instance AT.ToJSON GetGiftOnChainPurchaseTransaction where
  toJSON
    GetGiftOnChainPurchaseTransaction
      { gift_name   = gift_name_
      , owner_id    = owner_id_
      , gram_amount = gram_amount_
      , text        = text_
      , is_private  = is_private_
      }
        = A.object
          [ "@type"       A..= AT.String "getGiftOnChainPurchaseTransaction"
          , "gift_name"   A..= gift_name_
          , "owner_id"    A..= owner_id_
          , "gram_amount" A..= fmap I.writeInt64  gram_amount_
          , "text"        A..= text_
          , "is_private"  A..= is_private_
          ]

defaultGetGiftOnChainPurchaseTransaction :: GetGiftOnChainPurchaseTransaction
defaultGetGiftOnChainPurchaseTransaction =
  GetGiftOnChainPurchaseTransaction
    { gift_name   = Nothing
    , owner_id    = Nothing
    , gram_amount = Nothing
    , text        = Nothing
    , is_private  = Nothing
    }

