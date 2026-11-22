module TD.Query.SearchGiftsForResale
  (SearchGiftsForResale(..)
  , defaultSearchGiftsForResale
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.GiftForResaleOrder as GiftForResaleOrder
import qualified TD.Data.UpgradedGiftAttributeId as UpgradedGiftAttributeId
import qualified Data.Text as T

-- | Returns upgraded gifts that can be bought from other owners using sendResoldGift or getGiftOnChainPurchaseTransaction. Returns 'TD.Data.GiftsForResale.GiftsForResale'
data SearchGiftsForResale
  = SearchGiftsForResale
    { gift_id      :: Maybe Int                                               -- ^ Identifier of the regular gift that was upgraded to a unique gift
    , order        :: Maybe GiftForResaleOrder.GiftForResaleOrder             -- ^ Order in which the results will be sorted
    , for_crafting :: Maybe Bool                                              -- ^ Pass true to get only gifts suitable for crafting
    , for_stars    :: Maybe Bool                                              -- ^ Pass true to get gifts that can be bought using Telegram Stars. If none of for_stars, for_grams, and for_fragment is true, then gifts that can be bought using Telegram Stars or TON Grams are returned, except gifts sold on-chain. The filter must be shown only if getOption("show_gift_resale_star_filter") is true and must be selected by default if getOption("select_gift_resale_star_filter_by_default") is true
    , for_grams    :: Maybe Bool                                              -- ^ Pass true to get gifts that can be bought using TON Grams, including gifts sold on-chain using a fixed-price sale contract if getOption("can_buy_on_chain_fixed_price_gifts") is true. The filter must be shown only if getOption("show_gift_resale_gram_filter") is true and must be selected by default if getOption("select_gift_resale_gram_filter_by_default") is true
    , for_fragment :: Maybe Bool                                              -- ^ Pass true to get gifts sold on-chain on Fragment; may be true only if getOption("can_buy_on_chain_gifts") is true. Must be false if for_crafting is true or if the gift will be bought for another user or a channel chat
    , attributes   :: Maybe [UpgradedGiftAttributeId.UpgradedGiftAttributeId] -- ^ Attributes used to filter gifts. If multiple attributes of the same type are specified, then all of them are allowed. If no attributes of a specific type are specified, then all values for this attribute type are allowed
    , offset       :: Maybe T.Text                                            -- ^ Offset of the first entry to return as received from the previous request with the same order and attributes; use an empty string to get the first chunk of results
    , limit        :: Maybe Int                                               -- ^ The maximum number of gifts to return
    }
  deriving (Eq, Show)

instance I.ShortShow SearchGiftsForResale where
  shortShow
    SearchGiftsForResale
      { gift_id      = gift_id_
      , order        = order_
      , for_crafting = for_crafting_
      , for_stars    = for_stars_
      , for_grams    = for_grams_
      , for_fragment = for_fragment_
      , attributes   = attributes_
      , offset       = offset_
      , limit        = limit_
      }
        = "SearchGiftsForResale"
          ++ I.cc
          [ "gift_id"      `I.p` gift_id_
          , "order"        `I.p` order_
          , "for_crafting" `I.p` for_crafting_
          , "for_stars"    `I.p` for_stars_
          , "for_grams"    `I.p` for_grams_
          , "for_fragment" `I.p` for_fragment_
          , "attributes"   `I.p` attributes_
          , "offset"       `I.p` offset_
          , "limit"        `I.p` limit_
          ]

instance AT.ToJSON SearchGiftsForResale where
  toJSON
    SearchGiftsForResale
      { gift_id      = gift_id_
      , order        = order_
      , for_crafting = for_crafting_
      , for_stars    = for_stars_
      , for_grams    = for_grams_
      , for_fragment = for_fragment_
      , attributes   = attributes_
      , offset       = offset_
      , limit        = limit_
      }
        = A.object
          [ "@type"        A..= AT.String "searchGiftsForResale"
          , "gift_id"      A..= fmap I.writeInt64  gift_id_
          , "order"        A..= order_
          , "for_crafting" A..= for_crafting_
          , "for_stars"    A..= for_stars_
          , "for_grams"    A..= for_grams_
          , "for_fragment" A..= for_fragment_
          , "attributes"   A..= attributes_
          , "offset"       A..= offset_
          , "limit"        A..= limit_
          ]

defaultSearchGiftsForResale :: SearchGiftsForResale
defaultSearchGiftsForResale =
  SearchGiftsForResale
    { gift_id      = Nothing
    , order        = Nothing
    , for_crafting = Nothing
    , for_stars    = Nothing
    , for_grams    = Nothing
    , for_fragment = Nothing
    , attributes   = Nothing
    , offset       = Nothing
    , limit        = Nothing
    }

