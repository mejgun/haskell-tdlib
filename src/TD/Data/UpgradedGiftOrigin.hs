module TD.Data.UpgradedGiftOrigin
  (UpgradedGiftOrigin(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.GiftResalePrice as GiftResalePrice

-- | Describes origin from which the upgraded gift was obtained
data UpgradedGiftOrigin
  = UpgradedGiftOriginUpgrade -- ^ The gift was obtained by upgrading a previously received gift
    { gift_message_id :: Maybe Int -- ^ Identifier of the message with the regular gift that was upgraded; may be 0 or an identifier of a deleted message
    }
  | UpgradedGiftOriginTransfer -- ^ The gift was transferred from another owner
  | UpgradedGiftOriginResale -- ^ The gift was bought from another user
    { price :: Maybe GiftResalePrice.GiftResalePrice -- ^ Price paid for the gift
    }
  | UpgradedGiftOriginBlockchain -- ^ The minted gift was linked to a user or a chat and isn't owned by the current user. The gift can't be transferred or resold
  | UpgradedGiftOriginPrepaidUpgrade -- ^ The sender or receiver of the message has paid for the upgrade of the gift, which has been completed
  | UpgradedGiftOriginOffer -- ^ The gift was bought through an offer
    { price :: Maybe GiftResalePrice.GiftResalePrice -- ^ Price paid for the gift
    }
  | UpgradedGiftOriginCraft -- ^ The gift was crafted from other gifts
  | UpgradedGiftOriginOnChainResale -- ^ The gift was bought on the TON blockchain using a fixed-price sale contract
    { gram_amount :: Maybe Int -- ^ Price paid for the gift, in the smallest units of TON Grams
    }
  | UpgradedGiftOriginOnChainOffer -- ^ The gift was bought through an on-chain purchase offer
    { gram_amount :: Maybe Int -- ^ Price paid for the gift, in the smallest units of TON Grams
    }
  deriving (Eq, Show)

instance I.ShortShow UpgradedGiftOrigin where
  shortShow UpgradedGiftOriginUpgrade
    { gift_message_id = gift_message_id_
    }
      = "UpgradedGiftOriginUpgrade"
        ++ I.cc
        [ "gift_message_id" `I.p` gift_message_id_
        ]
  shortShow UpgradedGiftOriginTransfer
      = "UpgradedGiftOriginTransfer"
  shortShow UpgradedGiftOriginResale
    { price = price_
    }
      = "UpgradedGiftOriginResale"
        ++ I.cc
        [ "price" `I.p` price_
        ]
  shortShow UpgradedGiftOriginBlockchain
      = "UpgradedGiftOriginBlockchain"
  shortShow UpgradedGiftOriginPrepaidUpgrade
      = "UpgradedGiftOriginPrepaidUpgrade"
  shortShow UpgradedGiftOriginOffer
    { price = price_
    }
      = "UpgradedGiftOriginOffer"
        ++ I.cc
        [ "price" `I.p` price_
        ]
  shortShow UpgradedGiftOriginCraft
      = "UpgradedGiftOriginCraft"
  shortShow UpgradedGiftOriginOnChainResale
    { gram_amount = gram_amount_
    }
      = "UpgradedGiftOriginOnChainResale"
        ++ I.cc
        [ "gram_amount" `I.p` gram_amount_
        ]
  shortShow UpgradedGiftOriginOnChainOffer
    { gram_amount = gram_amount_
    }
      = "UpgradedGiftOriginOnChainOffer"
        ++ I.cc
        [ "gram_amount" `I.p` gram_amount_
        ]

instance AT.FromJSON UpgradedGiftOrigin where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "upgradedGiftOriginUpgrade"        -> parseUpgradedGiftOriginUpgrade v
      "upgradedGiftOriginTransfer"       -> pure UpgradedGiftOriginTransfer
      "upgradedGiftOriginResale"         -> parseUpgradedGiftOriginResale v
      "upgradedGiftOriginBlockchain"     -> pure UpgradedGiftOriginBlockchain
      "upgradedGiftOriginPrepaidUpgrade" -> pure UpgradedGiftOriginPrepaidUpgrade
      "upgradedGiftOriginOffer"          -> parseUpgradedGiftOriginOffer v
      "upgradedGiftOriginCraft"          -> pure UpgradedGiftOriginCraft
      "upgradedGiftOriginOnChainResale"  -> parseUpgradedGiftOriginOnChainResale v
      "upgradedGiftOriginOnChainOffer"   -> parseUpgradedGiftOriginOnChainOffer v
      _                                  -> mempty
    
    where
      parseUpgradedGiftOriginUpgrade :: A.Value -> AT.Parser UpgradedGiftOrigin
      parseUpgradedGiftOriginUpgrade = A.withObject "UpgradedGiftOriginUpgrade" $ \o -> do
        gift_message_id_ <- o A..:?  "gift_message_id"
        pure $ UpgradedGiftOriginUpgrade
          { gift_message_id = gift_message_id_
          }
      parseUpgradedGiftOriginResale :: A.Value -> AT.Parser UpgradedGiftOrigin
      parseUpgradedGiftOriginResale = A.withObject "UpgradedGiftOriginResale" $ \o -> do
        price_ <- o A..:?  "price"
        pure $ UpgradedGiftOriginResale
          { price = price_
          }
      parseUpgradedGiftOriginOffer :: A.Value -> AT.Parser UpgradedGiftOrigin
      parseUpgradedGiftOriginOffer = A.withObject "UpgradedGiftOriginOffer" $ \o -> do
        price_ <- o A..:?  "price"
        pure $ UpgradedGiftOriginOffer
          { price = price_
          }
      parseUpgradedGiftOriginOnChainResale :: A.Value -> AT.Parser UpgradedGiftOrigin
      parseUpgradedGiftOriginOnChainResale = A.withObject "UpgradedGiftOriginOnChainResale" $ \o -> do
        gram_amount_ <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        pure $ UpgradedGiftOriginOnChainResale
          { gram_amount = gram_amount_
          }
      parseUpgradedGiftOriginOnChainOffer :: A.Value -> AT.Parser UpgradedGiftOrigin
      parseUpgradedGiftOriginOnChainOffer = A.withObject "UpgradedGiftOriginOnChainOffer" $ \o -> do
        gram_amount_ <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        pure $ UpgradedGiftOriginOnChainOffer
          { gram_amount = gram_amount_
          }
  parseJSON _ = mempty

