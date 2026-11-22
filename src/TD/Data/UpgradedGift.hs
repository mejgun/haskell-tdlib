module TD.Data.UpgradedGift
  (UpgradedGift(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.UpgradedGiftModel as UpgradedGiftModel
import qualified TD.Data.UpgradedGiftSymbol as UpgradedGiftSymbol
import qualified TD.Data.UpgradedGiftBackdrop as UpgradedGiftBackdrop
import qualified TD.Data.UpgradedGiftOriginalDetails as UpgradedGiftOriginalDetails
import qualified TD.Data.UpgradedGiftColors as UpgradedGiftColors
import qualified TD.Data.GiftResaleParameters as GiftResaleParameters

data UpgradedGift
  = UpgradedGift -- ^ Describes an upgraded gift that can be transferred to another owner or minted as an NFT on the TON blockchain
    { _id                                     :: Maybe Int                                                     -- ^ Unique identifier of the gift
    , regular_gift_id                         :: Maybe Int                                                     -- ^ Unique identifier of the regular gift from which the gift was upgraded; may be 0 for a short period of time for old gifts from the database
    , publisher_chat_id                       :: Maybe Int                                                     -- ^ Identifier of the chat that published the gift; 0 if none
    , title                                   :: Maybe T.Text                                                  -- ^ The title of the upgraded gift
    , name                                    :: Maybe T.Text                                                  -- ^ Unique name of the upgraded gift that can be used with internalLinkTypeUpgradedGift or sendResoldGift
    , number                                  :: Maybe Int                                                     -- ^ Unique number of the upgraded gift among gifts upgraded from the same gift
    , total_upgraded_count                    :: Maybe Int                                                     -- ^ Total number of gifts that were upgraded from the same gift
    , max_upgraded_count                      :: Maybe Int                                                     -- ^ The maximum number of gifts that can be upgraded from the same gift
    , is_burned                               :: Maybe Bool                                                    -- ^ True, if the gift was used to craft another gift
    , is_crafted                              :: Maybe Bool                                                    -- ^ True, if the gift was crafted from other gifts
    , is_premium                              :: Maybe Bool                                                    -- ^ True, if the original gift could have been bought only by Telegram Premium subscribers
    , is_theme_available                      :: Maybe Bool                                                    -- ^ True, if the gift can be used to set a theme in a chat
    , used_theme_chat_id                      :: Maybe Int                                                     -- ^ Identifier of the chat for which the gift is used to set a theme; 0 if none or the gift isn't owned by the current user
    , host_id                                 :: Maybe MessageSender.MessageSender                             -- ^ Identifier of the user or the chat to which the minted gift is linked; may be null if none or unknown
    , owner_id                                :: Maybe MessageSender.MessageSender                             -- ^ Identifier of the user or the chat that owns the upgraded gift; may be null if none or unknown
    , owner_address                           :: Maybe T.Text                                                  -- ^ Address of the gift NFT owner on the TON blockchain; may be empty if none. Append the address to getOption("ton_blockchain_explorer_url") to get a link with information about the address
    , owner_name                              :: Maybe T.Text                                                  -- ^ Name of the owner for the case when the owner identifier and address aren't known
    , gift_address                            :: Maybe T.Text                                                  -- ^ Address of the gift NFT on the TON blockchain; empty if the gift isn't minted. Append the address to getOption("ton_blockchain_explorer_url") to get a link with information about the address
    , can_be_ton_wallet_card_background       :: Maybe Bool                                                    -- ^ True, if the gift NFT can be used as background_nft_address in setTonWalletCardStickers
    , model                                   :: Maybe UpgradedGiftModel.UpgradedGiftModel                     -- ^ Model of the upgraded gift
    , symbol                                  :: Maybe UpgradedGiftSymbol.UpgradedGiftSymbol                   -- ^ Symbol of the upgraded gift
    , backdrop                                :: Maybe UpgradedGiftBackdrop.UpgradedGiftBackdrop               -- ^ Backdrop of the upgraded gift
    , original_details                        :: Maybe UpgradedGiftOriginalDetails.UpgradedGiftOriginalDetails -- ^ Information about the originally sent gift; may be null if unknown
    , colors                                  :: Maybe UpgradedGiftColors.UpgradedGiftColors                   -- ^ Colors that can be set for user's name, background of empty chat photo, replies to messages, and link previews; may be null if none or unknown
    , uses_on_chain_resale                    :: Maybe Bool                                                    -- ^ True, if the gift must be bought, put up for sale, and delisted using getGiftOnChainPurchaseTransaction, getGiftOnChainListingTransaction, and getGiftOnChainDelistingTransaction; otherwise, sendResoldGift and setGiftResalePrice must be used
    , resale_parameters                       :: Maybe GiftResaleParameters.GiftResaleParameters               -- ^ Resale parameters of the gift; may be null if resale isn't possible
    , fee_basis_points                        :: Maybe Int                                                     -- ^ The fee for the sale of the gift, in basis points; 1 basis point is 0.01%; 0 if unknown. The fee is deducted from the price received by the seller
    , can_send_purchase_offer                 :: Maybe Bool                                                    -- ^ True, if an offer to purchase the gift can be sent using sendGiftPurchaseOffer
    , min_on_chain_purchase_offer_gram_amount :: Maybe Int                                                     -- ^ The minimum price for an on-chain offer to purchase the gift, in the smallest units of TON Grams; 0 if on-chain purchase offers can't be sent for the gift
    , craft_probability_per_mille             :: Maybe Int                                                     -- ^ Probability that the gift adds to the chance of successful crafting of a new gift; 0 if the gift can't be used for crafting
    , value_currency                          :: Maybe T.Text                                                  -- ^ ISO 4217 currency code of the currency in which the value of the gift is represented; may be empty if unavailable
    , value_amount                            :: Maybe Int                                                     -- ^ Estimated value of the gift, in the smallest units of the currency; 0 if unavailable
    , value_usd_amount                        :: Maybe Int                                                     -- ^ Estimated value of the gift in USD; in USD cents; 0 if unavailable
    }
  deriving (Eq, Show)

instance I.ShortShow UpgradedGift where
  shortShow UpgradedGift
    { _id                                     = _id_
    , regular_gift_id                         = regular_gift_id_
    , publisher_chat_id                       = publisher_chat_id_
    , title                                   = title_
    , name                                    = name_
    , number                                  = number_
    , total_upgraded_count                    = total_upgraded_count_
    , max_upgraded_count                      = max_upgraded_count_
    , is_burned                               = is_burned_
    , is_crafted                              = is_crafted_
    , is_premium                              = is_premium_
    , is_theme_available                      = is_theme_available_
    , used_theme_chat_id                      = used_theme_chat_id_
    , host_id                                 = host_id_
    , owner_id                                = owner_id_
    , owner_address                           = owner_address_
    , owner_name                              = owner_name_
    , gift_address                            = gift_address_
    , can_be_ton_wallet_card_background       = can_be_ton_wallet_card_background_
    , model                                   = model_
    , symbol                                  = symbol_
    , backdrop                                = backdrop_
    , original_details                        = original_details_
    , colors                                  = colors_
    , uses_on_chain_resale                    = uses_on_chain_resale_
    , resale_parameters                       = resale_parameters_
    , fee_basis_points                        = fee_basis_points_
    , can_send_purchase_offer                 = can_send_purchase_offer_
    , min_on_chain_purchase_offer_gram_amount = min_on_chain_purchase_offer_gram_amount_
    , craft_probability_per_mille             = craft_probability_per_mille_
    , value_currency                          = value_currency_
    , value_amount                            = value_amount_
    , value_usd_amount                        = value_usd_amount_
    }
      = "UpgradedGift"
        ++ I.cc
        [ "_id"                                     `I.p` _id_
        , "regular_gift_id"                         `I.p` regular_gift_id_
        , "publisher_chat_id"                       `I.p` publisher_chat_id_
        , "title"                                   `I.p` title_
        , "name"                                    `I.p` name_
        , "number"                                  `I.p` number_
        , "total_upgraded_count"                    `I.p` total_upgraded_count_
        , "max_upgraded_count"                      `I.p` max_upgraded_count_
        , "is_burned"                               `I.p` is_burned_
        , "is_crafted"                              `I.p` is_crafted_
        , "is_premium"                              `I.p` is_premium_
        , "is_theme_available"                      `I.p` is_theme_available_
        , "used_theme_chat_id"                      `I.p` used_theme_chat_id_
        , "host_id"                                 `I.p` host_id_
        , "owner_id"                                `I.p` owner_id_
        , "owner_address"                           `I.p` owner_address_
        , "owner_name"                              `I.p` owner_name_
        , "gift_address"                            `I.p` gift_address_
        , "can_be_ton_wallet_card_background"       `I.p` can_be_ton_wallet_card_background_
        , "model"                                   `I.p` model_
        , "symbol"                                  `I.p` symbol_
        , "backdrop"                                `I.p` backdrop_
        , "original_details"                        `I.p` original_details_
        , "colors"                                  `I.p` colors_
        , "uses_on_chain_resale"                    `I.p` uses_on_chain_resale_
        , "resale_parameters"                       `I.p` resale_parameters_
        , "fee_basis_points"                        `I.p` fee_basis_points_
        , "can_send_purchase_offer"                 `I.p` can_send_purchase_offer_
        , "min_on_chain_purchase_offer_gram_amount" `I.p` min_on_chain_purchase_offer_gram_amount_
        , "craft_probability_per_mille"             `I.p` craft_probability_per_mille_
        , "value_currency"                          `I.p` value_currency_
        , "value_amount"                            `I.p` value_amount_
        , "value_usd_amount"                        `I.p` value_usd_amount_
        ]

instance AT.FromJSON UpgradedGift where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "upgradedGift" -> parseUpgradedGift v
      _              -> mempty
    
    where
      parseUpgradedGift :: A.Value -> AT.Parser UpgradedGift
      parseUpgradedGift = A.withObject "UpgradedGift" $ \o -> do
        _id_                                     <- fmap I.readInt64 <$> o A..:?  "id"
        regular_gift_id_                         <- fmap I.readInt64 <$> o A..:?  "regular_gift_id"
        publisher_chat_id_                       <- o A..:?                       "publisher_chat_id"
        title_                                   <- o A..:?                       "title"
        name_                                    <- o A..:?                       "name"
        number_                                  <- o A..:?                       "number"
        total_upgraded_count_                    <- o A..:?                       "total_upgraded_count"
        max_upgraded_count_                      <- o A..:?                       "max_upgraded_count"
        is_burned_                               <- o A..:?                       "is_burned"
        is_crafted_                              <- o A..:?                       "is_crafted"
        is_premium_                              <- o A..:?                       "is_premium"
        is_theme_available_                      <- o A..:?                       "is_theme_available"
        used_theme_chat_id_                      <- o A..:?                       "used_theme_chat_id"
        host_id_                                 <- o A..:?                       "host_id"
        owner_id_                                <- o A..:?                       "owner_id"
        owner_address_                           <- o A..:?                       "owner_address"
        owner_name_                              <- o A..:?                       "owner_name"
        gift_address_                            <- o A..:?                       "gift_address"
        can_be_ton_wallet_card_background_       <- o A..:?                       "can_be_ton_wallet_card_background"
        model_                                   <- o A..:?                       "model"
        symbol_                                  <- o A..:?                       "symbol"
        backdrop_                                <- o A..:?                       "backdrop"
        original_details_                        <- o A..:?                       "original_details"
        colors_                                  <- o A..:?                       "colors"
        uses_on_chain_resale_                    <- o A..:?                       "uses_on_chain_resale"
        resale_parameters_                       <- o A..:?                       "resale_parameters"
        fee_basis_points_                        <- o A..:?                       "fee_basis_points"
        can_send_purchase_offer_                 <- o A..:?                       "can_send_purchase_offer"
        min_on_chain_purchase_offer_gram_amount_ <- fmap I.readInt64 <$> o A..:?  "min_on_chain_purchase_offer_gram_amount"
        craft_probability_per_mille_             <- o A..:?                       "craft_probability_per_mille"
        value_currency_                          <- o A..:?                       "value_currency"
        value_amount_                            <- o A..:?                       "value_amount"
        value_usd_amount_                        <- o A..:?                       "value_usd_amount"
        pure $ UpgradedGift
          { _id                                     = _id_
          , regular_gift_id                         = regular_gift_id_
          , publisher_chat_id                       = publisher_chat_id_
          , title                                   = title_
          , name                                    = name_
          , number                                  = number_
          , total_upgraded_count                    = total_upgraded_count_
          , max_upgraded_count                      = max_upgraded_count_
          , is_burned                               = is_burned_
          , is_crafted                              = is_crafted_
          , is_premium                              = is_premium_
          , is_theme_available                      = is_theme_available_
          , used_theme_chat_id                      = used_theme_chat_id_
          , host_id                                 = host_id_
          , owner_id                                = owner_id_
          , owner_address                           = owner_address_
          , owner_name                              = owner_name_
          , gift_address                            = gift_address_
          , can_be_ton_wallet_card_background       = can_be_ton_wallet_card_background_
          , model                                   = model_
          , symbol                                  = symbol_
          , backdrop                                = backdrop_
          , original_details                        = original_details_
          , colors                                  = colors_
          , uses_on_chain_resale                    = uses_on_chain_resale_
          , resale_parameters                       = resale_parameters_
          , fee_basis_points                        = fee_basis_points_
          , can_send_purchase_offer                 = can_send_purchase_offer_
          , min_on_chain_purchase_offer_gram_amount = min_on_chain_purchase_offer_gram_amount_
          , craft_probability_per_mille             = craft_probability_per_mille_
          , value_currency                          = value_currency_
          , value_amount                            = value_amount_
          , value_usd_amount                        = value_usd_amount_
          }
  parseJSON _ = mempty

