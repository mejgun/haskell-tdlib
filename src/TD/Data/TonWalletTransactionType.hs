module TD.Data.TonWalletTransactionType
  (TonWalletTransactionType(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.TonNft as TonNft

-- | Describes type of transaction with a TON wallet
data TonWalletTransactionType
  = TonWalletTransactionTypeOnRampDeposit -- ^ The transaction is a deposit from an on-ramp provider
    { amount        :: Maybe Int    -- ^ The received amount, in the smallest units of TON Grams
    , provider_name :: Maybe T.Text -- ^ Name of the on-ramp provider
    }
  | TonWalletTransactionTypeTransfer -- ^ A transfer of TON Grams to or from the wallet
    { amount               :: Maybe Int    -- ^ The received amount, in the smallest units of TON Grams; negative for outgoing transactions
    , is_gasless           :: Maybe Bool   -- ^ True, if the fee was paid by Telegram
    , comment              :: Maybe T.Text -- ^ Comment added to the transaction
    , is_comment_encrypted :: Maybe Bool   -- ^ True, if the comment is encrypted and must be decrypted using the user's private key
    }
  | TonWalletTransactionTypeNftTransfer -- ^ A transfer of a TON NFT to or from the wallet
    { nft                  :: Maybe TonNft.TonNft -- ^ The transferred NFT
    , is_outgoing          :: Maybe Bool          -- ^ True, if the transfer is outgoing
    , comment              :: Maybe T.Text        -- ^ Comment added to the transaction
    , is_comment_encrypted :: Maybe Bool          -- ^ True, if the comment is encrypted and must be decrypted using the user's private key
    }
  | TonWalletTransactionTypeTelegramGiftTransfer -- ^ A Telegram gift was minted as a TON NFT directly to the wallet, or a minted gift was linked to or unlinked from a Telegram account. Information about the other user isn't available
    { nft         :: Maybe TonNft.TonNft -- ^ The minted or transferred NFT
    , is_outgoing :: Maybe Bool          -- ^ True, if the transfer is from the wallet to Telegram
    , is_saved    :: Maybe Bool          -- ^ True, if the gift was displayed on the current user's profile page before or after the transfer
    }
  | TonWalletTransactionTypeTelegramGiftPurchase -- ^ A Telegram gift was bought on the TON blockchain
    { nft    :: Maybe TonNft.TonNft -- ^ The bought NFT; may be null if unknown
    , amount :: Maybe Int           -- ^ The amount paid for the gift, in the smallest units of TON Grams; always negative
    }
  | TonWalletTransactionTypeTelegramGiftSale -- ^ A Telegram gift was sold on the TON blockchain
    { nft    :: Maybe TonNft.TonNft -- ^ The sold NFT; may be null if unknown
    , amount :: Maybe Int           -- ^ The amount received for the gift, in the smallest units of TON Grams
    }
  | TonWalletTransactionTypeTelegramGiftListing -- ^ A Telegram gift was put up for sale on the TON blockchain or its price was changed
    { nft       :: Maybe TonNft.TonNft -- ^ The NFT put up for sale; may be null if unknown
    , old_price :: Maybe Int           -- ^ The previous price of the gift, in the smallest units of TON Grams; 0 if the gift wasn't on sale before
    , price     :: Maybe Int           -- ^ The new price of the gift, in the smallest units of TON Grams
    , amount    :: Maybe Int           -- ^ The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
    }
  | TonWalletTransactionTypeTelegramGiftDelisting -- ^ A Telegram gift was removed from sale on the TON blockchain
    { nft    :: Maybe TonNft.TonNft -- ^ The NFT removed from sale; may be null if unknown
    , amount :: Maybe Int           -- ^ The cost of the action including refunds, in the smallest units of TON Grams; negative for outgoing transactions
    }
  | TonWalletTransactionTypeTelegramGiftOfferCreation -- ^ An offer to buy a Telegram gift was created on the TON blockchain and the funds were placed in escrow
    { nft                  :: Maybe TonNft.TonNft -- ^ The NFT for which the offer was created; may be null if unknown
    , offer_address        :: Maybe T.Text        -- ^ Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
    , counterparty_address :: Maybe T.Text        -- ^ Address of the seller on the TON blockchain; may be empty if unknown
    , price                :: Maybe Int           -- ^ The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
    , amount               :: Maybe Int           -- ^ The total amount placed in escrow, including the price, the service fee, and the rent and execution fees, in the smallest units of TON Grams
    , service_fee_amount   :: Maybe Int           -- ^ The service fee for the offer, in the smallest units of TON Grams; included in amount
    , expiration_date      :: Maybe Int           -- ^ Point in time (Unix timestamp) when the offer expires; 0 if unknown
    }
  | TonWalletTransactionTypeTelegramGiftOfferAcceptance -- ^ An offer to buy a Telegram gift was accepted on the TON blockchain. The buyer received the NFT and the seller received the price
    { nft                  :: Maybe TonNft.TonNft -- ^ The NFT for which the offer was created; may be null if unknown
    , is_buyer             :: Maybe Bool          -- ^ True, if the current user is the buyer of the NFT; otherwise, the current user is the seller of the NFT
    , offer_address        :: Maybe T.Text        -- ^ Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
    , counterparty_address :: Maybe T.Text        -- ^ Address of the other party on the TON blockchain: the seller for the buyer and the buyer for the seller
    , price                :: Maybe Int           -- ^ The price of the NFT without the service fee and blockchain fees, in the smallest units of TON Grams
    , service_fee_amount   :: Maybe Int           -- ^ The service fee for the offer, in the smallest units of TON Grams
    }
  | TonWalletTransactionTypeTelegramGiftOfferCancellation -- ^ An offer to buy a Telegram gift was canceled by the buyer on the TON blockchain
    { nft                  :: Maybe TonNft.TonNft -- ^ The NFT for which the offer was created; may be null if unknown
    , offer_address        :: Maybe T.Text        -- ^ Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
    , counterparty_address :: Maybe T.Text        -- ^ Address of the seller on the TON blockchain; may be empty if unknown
    , price                :: Maybe Int           -- ^ The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
    , refund_amount        :: Maybe Int           -- ^ The amount returned to the buyer, in the smallest units of TON Grams
    , fine_amount          :: Maybe Int           -- ^ The fine for the cancellation of the offer, in the smallest units of TON Grams; -1 if unknown
    }
  | TonWalletTransactionTypeTelegramGiftOfferDecline -- ^ An offer to buy a Telegram gift was declined by the owner of the NFT or canceled by Telegram on the TON blockchain
    { nft                  :: Maybe TonNft.TonNft -- ^ The NFT for which the offer was created; may be null if unknown
    , offer_address        :: Maybe T.Text        -- ^ Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
    , counterparty_address :: Maybe T.Text        -- ^ Address of the seller on the TON blockchain; may be empty if unknown
    , price                :: Maybe Int           -- ^ The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
    , refund_amount        :: Maybe Int           -- ^ The amount returned to the buyer, in the smallest units of TON Grams
    }
  | TonWalletTransactionTypeTelegramGiftOfferExpiration -- ^ An offer to buy a Telegram gift has expired on the TON blockchain
    { nft                  :: Maybe TonNft.TonNft -- ^ The NFT for which the offer was created; may be null if unknown
    , offer_address        :: Maybe T.Text        -- ^ Address of the smart contract of the offer on the TON blockchain; the same for all transactions related to the offer
    , counterparty_address :: Maybe T.Text        -- ^ Address of the seller on the TON blockchain; may be empty if unknown
    , price                :: Maybe Int           -- ^ The offered price for the NFT without the service fee and blockchain fees, in the smallest units of TON Grams; 0 if unknown
    , refund_amount        :: Maybe Int           -- ^ The amount returned to the buyer, in the smallest units of TON Grams
    }
  | TonWalletTransactionTypeStakingDeposit -- ^ TON Grams were deposited for staking
    { amount :: Maybe Int -- ^ The deposited amount, in the smallest units of TON Grams; always negative
    }
  | TonWalletTransactionTypeStakingWithdrawal -- ^ Staked TON Grams were withdrawn to the wallet
    { amount :: Maybe Int -- ^ The received amount including staking rewards, in the smallest units of TON Grams
    }
  | TonWalletTransactionTypeStakingWithdrawalRequest -- ^ A withdrawal of staked TON Grams was requested. The TON Grams will be received in a separate transaction after the end of the current staking round
  | TonWalletTransactionTypeKeyChange -- ^ Change of the wallet key
  deriving (Eq, Show)

instance I.ShortShow TonWalletTransactionType where
  shortShow TonWalletTransactionTypeOnRampDeposit
    { amount        = amount_
    , provider_name = provider_name_
    }
      = "TonWalletTransactionTypeOnRampDeposit"
        ++ I.cc
        [ "amount"        `I.p` amount_
        , "provider_name" `I.p` provider_name_
        ]
  shortShow TonWalletTransactionTypeTransfer
    { amount               = amount_
    , is_gasless           = is_gasless_
    , comment              = comment_
    , is_comment_encrypted = is_comment_encrypted_
    }
      = "TonWalletTransactionTypeTransfer"
        ++ I.cc
        [ "amount"               `I.p` amount_
        , "is_gasless"           `I.p` is_gasless_
        , "comment"              `I.p` comment_
        , "is_comment_encrypted" `I.p` is_comment_encrypted_
        ]
  shortShow TonWalletTransactionTypeNftTransfer
    { nft                  = nft_
    , is_outgoing          = is_outgoing_
    , comment              = comment_
    , is_comment_encrypted = is_comment_encrypted_
    }
      = "TonWalletTransactionTypeNftTransfer"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "is_outgoing"          `I.p` is_outgoing_
        , "comment"              `I.p` comment_
        , "is_comment_encrypted" `I.p` is_comment_encrypted_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftTransfer
    { nft         = nft_
    , is_outgoing = is_outgoing_
    , is_saved    = is_saved_
    }
      = "TonWalletTransactionTypeTelegramGiftTransfer"
        ++ I.cc
        [ "nft"         `I.p` nft_
        , "is_outgoing" `I.p` is_outgoing_
        , "is_saved"    `I.p` is_saved_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftPurchase
    { nft    = nft_
    , amount = amount_
    }
      = "TonWalletTransactionTypeTelegramGiftPurchase"
        ++ I.cc
        [ "nft"    `I.p` nft_
        , "amount" `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftSale
    { nft    = nft_
    , amount = amount_
    }
      = "TonWalletTransactionTypeTelegramGiftSale"
        ++ I.cc
        [ "nft"    `I.p` nft_
        , "amount" `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftListing
    { nft       = nft_
    , old_price = old_price_
    , price     = price_
    , amount    = amount_
    }
      = "TonWalletTransactionTypeTelegramGiftListing"
        ++ I.cc
        [ "nft"       `I.p` nft_
        , "old_price" `I.p` old_price_
        , "price"     `I.p` price_
        , "amount"    `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftDelisting
    { nft    = nft_
    , amount = amount_
    }
      = "TonWalletTransactionTypeTelegramGiftDelisting"
        ++ I.cc
        [ "nft"    `I.p` nft_
        , "amount" `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftOfferCreation
    { nft                  = nft_
    , offer_address        = offer_address_
    , counterparty_address = counterparty_address_
    , price                = price_
    , amount               = amount_
    , service_fee_amount   = service_fee_amount_
    , expiration_date      = expiration_date_
    }
      = "TonWalletTransactionTypeTelegramGiftOfferCreation"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "offer_address"        `I.p` offer_address_
        , "counterparty_address" `I.p` counterparty_address_
        , "price"                `I.p` price_
        , "amount"               `I.p` amount_
        , "service_fee_amount"   `I.p` service_fee_amount_
        , "expiration_date"      `I.p` expiration_date_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftOfferAcceptance
    { nft                  = nft_
    , is_buyer             = is_buyer_
    , offer_address        = offer_address_
    , counterparty_address = counterparty_address_
    , price                = price_
    , service_fee_amount   = service_fee_amount_
    }
      = "TonWalletTransactionTypeTelegramGiftOfferAcceptance"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "is_buyer"             `I.p` is_buyer_
        , "offer_address"        `I.p` offer_address_
        , "counterparty_address" `I.p` counterparty_address_
        , "price"                `I.p` price_
        , "service_fee_amount"   `I.p` service_fee_amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftOfferCancellation
    { nft                  = nft_
    , offer_address        = offer_address_
    , counterparty_address = counterparty_address_
    , price                = price_
    , refund_amount        = refund_amount_
    , fine_amount          = fine_amount_
    }
      = "TonWalletTransactionTypeTelegramGiftOfferCancellation"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "offer_address"        `I.p` offer_address_
        , "counterparty_address" `I.p` counterparty_address_
        , "price"                `I.p` price_
        , "refund_amount"        `I.p` refund_amount_
        , "fine_amount"          `I.p` fine_amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftOfferDecline
    { nft                  = nft_
    , offer_address        = offer_address_
    , counterparty_address = counterparty_address_
    , price                = price_
    , refund_amount        = refund_amount_
    }
      = "TonWalletTransactionTypeTelegramGiftOfferDecline"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "offer_address"        `I.p` offer_address_
        , "counterparty_address" `I.p` counterparty_address_
        , "price"                `I.p` price_
        , "refund_amount"        `I.p` refund_amount_
        ]
  shortShow TonWalletTransactionTypeTelegramGiftOfferExpiration
    { nft                  = nft_
    , offer_address        = offer_address_
    , counterparty_address = counterparty_address_
    , price                = price_
    , refund_amount        = refund_amount_
    }
      = "TonWalletTransactionTypeTelegramGiftOfferExpiration"
        ++ I.cc
        [ "nft"                  `I.p` nft_
        , "offer_address"        `I.p` offer_address_
        , "counterparty_address" `I.p` counterparty_address_
        , "price"                `I.p` price_
        , "refund_amount"        `I.p` refund_amount_
        ]
  shortShow TonWalletTransactionTypeStakingDeposit
    { amount = amount_
    }
      = "TonWalletTransactionTypeStakingDeposit"
        ++ I.cc
        [ "amount" `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeStakingWithdrawal
    { amount = amount_
    }
      = "TonWalletTransactionTypeStakingWithdrawal"
        ++ I.cc
        [ "amount" `I.p` amount_
        ]
  shortShow TonWalletTransactionTypeStakingWithdrawalRequest
      = "TonWalletTransactionTypeStakingWithdrawalRequest"
  shortShow TonWalletTransactionTypeKeyChange
      = "TonWalletTransactionTypeKeyChange"

instance AT.FromJSON TonWalletTransactionType where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "tonWalletTransactionTypeOnRampDeposit"                 -> parseTonWalletTransactionTypeOnRampDeposit v
      "tonWalletTransactionTypeTransfer"                      -> parseTonWalletTransactionTypeTransfer v
      "tonWalletTransactionTypeNftTransfer"                   -> parseTonWalletTransactionTypeNftTransfer v
      "tonWalletTransactionTypeTelegramGiftTransfer"          -> parseTonWalletTransactionTypeTelegramGiftTransfer v
      "tonWalletTransactionTypeTelegramGiftPurchase"          -> parseTonWalletTransactionTypeTelegramGiftPurchase v
      "tonWalletTransactionTypeTelegramGiftSale"              -> parseTonWalletTransactionTypeTelegramGiftSale v
      "tonWalletTransactionTypeTelegramGiftListing"           -> parseTonWalletTransactionTypeTelegramGiftListing v
      "tonWalletTransactionTypeTelegramGiftDelisting"         -> parseTonWalletTransactionTypeTelegramGiftDelisting v
      "tonWalletTransactionTypeTelegramGiftOfferCreation"     -> parseTonWalletTransactionTypeTelegramGiftOfferCreation v
      "tonWalletTransactionTypeTelegramGiftOfferAcceptance"   -> parseTonWalletTransactionTypeTelegramGiftOfferAcceptance v
      "tonWalletTransactionTypeTelegramGiftOfferCancellation" -> parseTonWalletTransactionTypeTelegramGiftOfferCancellation v
      "tonWalletTransactionTypeTelegramGiftOfferDecline"      -> parseTonWalletTransactionTypeTelegramGiftOfferDecline v
      "tonWalletTransactionTypeTelegramGiftOfferExpiration"   -> parseTonWalletTransactionTypeTelegramGiftOfferExpiration v
      "tonWalletTransactionTypeStakingDeposit"                -> parseTonWalletTransactionTypeStakingDeposit v
      "tonWalletTransactionTypeStakingWithdrawal"             -> parseTonWalletTransactionTypeStakingWithdrawal v
      "tonWalletTransactionTypeStakingWithdrawalRequest"      -> pure TonWalletTransactionTypeStakingWithdrawalRequest
      "tonWalletTransactionTypeKeyChange"                     -> pure TonWalletTransactionTypeKeyChange
      _                                                       -> mempty
    
    where
      parseTonWalletTransactionTypeOnRampDeposit :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeOnRampDeposit = A.withObject "TonWalletTransactionTypeOnRampDeposit" $ \o -> do
        amount_        <- fmap I.readInt64 <$> o A..:?  "amount"
        provider_name_ <- o A..:?                       "provider_name"
        pure $ TonWalletTransactionTypeOnRampDeposit
          { amount        = amount_
          , provider_name = provider_name_
          }
      parseTonWalletTransactionTypeTransfer :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTransfer = A.withObject "TonWalletTransactionTypeTransfer" $ \o -> do
        amount_               <- fmap I.readInt64 <$> o A..:?  "amount"
        is_gasless_           <- o A..:?                       "is_gasless"
        comment_              <- o A..:?                       "comment"
        is_comment_encrypted_ <- o A..:?                       "is_comment_encrypted"
        pure $ TonWalletTransactionTypeTransfer
          { amount               = amount_
          , is_gasless           = is_gasless_
          , comment              = comment_
          , is_comment_encrypted = is_comment_encrypted_
          }
      parseTonWalletTransactionTypeNftTransfer :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeNftTransfer = A.withObject "TonWalletTransactionTypeNftTransfer" $ \o -> do
        nft_                  <- o A..:?  "nft"
        is_outgoing_          <- o A..:?  "is_outgoing"
        comment_              <- o A..:?  "comment"
        is_comment_encrypted_ <- o A..:?  "is_comment_encrypted"
        pure $ TonWalletTransactionTypeNftTransfer
          { nft                  = nft_
          , is_outgoing          = is_outgoing_
          , comment              = comment_
          , is_comment_encrypted = is_comment_encrypted_
          }
      parseTonWalletTransactionTypeTelegramGiftTransfer :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftTransfer = A.withObject "TonWalletTransactionTypeTelegramGiftTransfer" $ \o -> do
        nft_         <- o A..:?  "nft"
        is_outgoing_ <- o A..:?  "is_outgoing"
        is_saved_    <- o A..:?  "is_saved"
        pure $ TonWalletTransactionTypeTelegramGiftTransfer
          { nft         = nft_
          , is_outgoing = is_outgoing_
          , is_saved    = is_saved_
          }
      parseTonWalletTransactionTypeTelegramGiftPurchase :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftPurchase = A.withObject "TonWalletTransactionTypeTelegramGiftPurchase" $ \o -> do
        nft_    <- o A..:?                       "nft"
        amount_ <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeTelegramGiftPurchase
          { nft    = nft_
          , amount = amount_
          }
      parseTonWalletTransactionTypeTelegramGiftSale :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftSale = A.withObject "TonWalletTransactionTypeTelegramGiftSale" $ \o -> do
        nft_    <- o A..:?                       "nft"
        amount_ <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeTelegramGiftSale
          { nft    = nft_
          , amount = amount_
          }
      parseTonWalletTransactionTypeTelegramGiftListing :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftListing = A.withObject "TonWalletTransactionTypeTelegramGiftListing" $ \o -> do
        nft_       <- o A..:?                       "nft"
        old_price_ <- fmap I.readInt64 <$> o A..:?  "old_price"
        price_     <- fmap I.readInt64 <$> o A..:?  "price"
        amount_    <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeTelegramGiftListing
          { nft       = nft_
          , old_price = old_price_
          , price     = price_
          , amount    = amount_
          }
      parseTonWalletTransactionTypeTelegramGiftDelisting :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftDelisting = A.withObject "TonWalletTransactionTypeTelegramGiftDelisting" $ \o -> do
        nft_    <- o A..:?                       "nft"
        amount_ <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeTelegramGiftDelisting
          { nft    = nft_
          , amount = amount_
          }
      parseTonWalletTransactionTypeTelegramGiftOfferCreation :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftOfferCreation = A.withObject "TonWalletTransactionTypeTelegramGiftOfferCreation" $ \o -> do
        nft_                  <- o A..:?                       "nft"
        offer_address_        <- o A..:?                       "offer_address"
        counterparty_address_ <- o A..:?                       "counterparty_address"
        price_                <- fmap I.readInt64 <$> o A..:?  "price"
        amount_               <- fmap I.readInt64 <$> o A..:?  "amount"
        service_fee_amount_   <- fmap I.readInt64 <$> o A..:?  "service_fee_amount"
        expiration_date_      <- o A..:?                       "expiration_date"
        pure $ TonWalletTransactionTypeTelegramGiftOfferCreation
          { nft                  = nft_
          , offer_address        = offer_address_
          , counterparty_address = counterparty_address_
          , price                = price_
          , amount               = amount_
          , service_fee_amount   = service_fee_amount_
          , expiration_date      = expiration_date_
          }
      parseTonWalletTransactionTypeTelegramGiftOfferAcceptance :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftOfferAcceptance = A.withObject "TonWalletTransactionTypeTelegramGiftOfferAcceptance" $ \o -> do
        nft_                  <- o A..:?                       "nft"
        is_buyer_             <- o A..:?                       "is_buyer"
        offer_address_        <- o A..:?                       "offer_address"
        counterparty_address_ <- o A..:?                       "counterparty_address"
        price_                <- fmap I.readInt64 <$> o A..:?  "price"
        service_fee_amount_   <- fmap I.readInt64 <$> o A..:?  "service_fee_amount"
        pure $ TonWalletTransactionTypeTelegramGiftOfferAcceptance
          { nft                  = nft_
          , is_buyer             = is_buyer_
          , offer_address        = offer_address_
          , counterparty_address = counterparty_address_
          , price                = price_
          , service_fee_amount   = service_fee_amount_
          }
      parseTonWalletTransactionTypeTelegramGiftOfferCancellation :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftOfferCancellation = A.withObject "TonWalletTransactionTypeTelegramGiftOfferCancellation" $ \o -> do
        nft_                  <- o A..:?                       "nft"
        offer_address_        <- o A..:?                       "offer_address"
        counterparty_address_ <- o A..:?                       "counterparty_address"
        price_                <- fmap I.readInt64 <$> o A..:?  "price"
        refund_amount_        <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        fine_amount_          <- fmap I.readInt64 <$> o A..:?  "fine_amount"
        pure $ TonWalletTransactionTypeTelegramGiftOfferCancellation
          { nft                  = nft_
          , offer_address        = offer_address_
          , counterparty_address = counterparty_address_
          , price                = price_
          , refund_amount        = refund_amount_
          , fine_amount          = fine_amount_
          }
      parseTonWalletTransactionTypeTelegramGiftOfferDecline :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftOfferDecline = A.withObject "TonWalletTransactionTypeTelegramGiftOfferDecline" $ \o -> do
        nft_                  <- o A..:?                       "nft"
        offer_address_        <- o A..:?                       "offer_address"
        counterparty_address_ <- o A..:?                       "counterparty_address"
        price_                <- fmap I.readInt64 <$> o A..:?  "price"
        refund_amount_        <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        pure $ TonWalletTransactionTypeTelegramGiftOfferDecline
          { nft                  = nft_
          , offer_address        = offer_address_
          , counterparty_address = counterparty_address_
          , price                = price_
          , refund_amount        = refund_amount_
          }
      parseTonWalletTransactionTypeTelegramGiftOfferExpiration :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeTelegramGiftOfferExpiration = A.withObject "TonWalletTransactionTypeTelegramGiftOfferExpiration" $ \o -> do
        nft_                  <- o A..:?                       "nft"
        offer_address_        <- o A..:?                       "offer_address"
        counterparty_address_ <- o A..:?                       "counterparty_address"
        price_                <- fmap I.readInt64 <$> o A..:?  "price"
        refund_amount_        <- fmap I.readInt64 <$> o A..:?  "refund_amount"
        pure $ TonWalletTransactionTypeTelegramGiftOfferExpiration
          { nft                  = nft_
          , offer_address        = offer_address_
          , counterparty_address = counterparty_address_
          , price                = price_
          , refund_amount        = refund_amount_
          }
      parseTonWalletTransactionTypeStakingDeposit :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeStakingDeposit = A.withObject "TonWalletTransactionTypeStakingDeposit" $ \o -> do
        amount_ <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeStakingDeposit
          { amount = amount_
          }
      parseTonWalletTransactionTypeStakingWithdrawal :: A.Value -> AT.Parser TonWalletTransactionType
      parseTonWalletTransactionTypeStakingWithdrawal = A.withObject "TonWalletTransactionTypeStakingWithdrawal" $ \o -> do
        amount_ <- fmap I.readInt64 <$> o A..:?  "amount"
        pure $ TonWalletTransactionTypeStakingWithdrawal
          { amount = amount_
          }
  parseJSON _ = mempty

