module TD.Data.GiftResaleParameters
  (GiftResaleParameters(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

data GiftResaleParameters
  = GiftResaleParameters -- ^ Describes parameters of a unique gift available for resale
    { star_count        :: Maybe Int  -- ^ Resale price of the gift in Telegram Stars
    , gram_cent_count   :: Maybe Int  -- ^ Resale price of the gift in 1/100 of a TON Gram
    , gram_amount       :: Maybe Int  -- ^ Exact resale price of the gift, in the smallest units of TON Grams; must be passed to getGiftOnChainPurchaseTransaction if upgradedGift.uses_on_chain_resale is true
    , gram_only         :: Maybe Bool -- ^ True, if the gift can be bought only using Grams
    , is_fixed_on_chain :: Maybe Bool -- ^ True, if the gift is sold on-chain using a fixed-price sale contract
    , can_be_managed    :: Maybe Bool -- ^ True, if the sale of the gift is managed by the current user. If upgradedGift.uses_on_chain_resale is true, then the sale can be canceled using getGiftOnChainDelistingTransaction, and the price can be changed using getGiftOnChainListingTransaction if is_fixed_on_chain is true. Otherwise, the price can be changed and the sale can be canceled using setGiftResalePrice
    }
  deriving (Eq, Show)

instance I.ShortShow GiftResaleParameters where
  shortShow GiftResaleParameters
    { star_count        = star_count_
    , gram_cent_count   = gram_cent_count_
    , gram_amount       = gram_amount_
    , gram_only         = gram_only_
    , is_fixed_on_chain = is_fixed_on_chain_
    , can_be_managed    = can_be_managed_
    }
      = "GiftResaleParameters"
        ++ I.cc
        [ "star_count"        `I.p` star_count_
        , "gram_cent_count"   `I.p` gram_cent_count_
        , "gram_amount"       `I.p` gram_amount_
        , "gram_only"         `I.p` gram_only_
        , "is_fixed_on_chain" `I.p` is_fixed_on_chain_
        , "can_be_managed"    `I.p` can_be_managed_
        ]

instance AT.FromJSON GiftResaleParameters where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "giftResaleParameters" -> parseGiftResaleParameters v
      _                      -> mempty
    
    where
      parseGiftResaleParameters :: A.Value -> AT.Parser GiftResaleParameters
      parseGiftResaleParameters = A.withObject "GiftResaleParameters" $ \o -> do
        star_count_        <- o A..:?                       "star_count"
        gram_cent_count_   <- o A..:?                       "gram_cent_count"
        gram_amount_       <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        gram_only_         <- o A..:?                       "gram_only"
        is_fixed_on_chain_ <- o A..:?                       "is_fixed_on_chain"
        can_be_managed_    <- o A..:?                       "can_be_managed"
        pure $ GiftResaleParameters
          { star_count        = star_count_
          , gram_cent_count   = gram_cent_count_
          , gram_amount       = gram_amount_
          , gram_only         = gram_only_
          , is_fixed_on_chain = is_fixed_on_chain_
          , can_be_managed    = can_be_managed_
          }
  parseJSON _ = mempty

