module TD.Data.TonWalletStakingInfo
  (TonWalletStakingInfo(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

data TonWalletStakingInfo
  = TonWalletStakingInfo -- ^ Contains information about staking of TON Grams from the TON wallet of the current user
    { is_halted           :: Maybe Bool   -- ^ True, if staking is temporarily halted; all staking operations are unavailable
    , are_deposits_closed :: Maybe Bool   -- ^ True, if new deposits aren't accepted; staked TON Grams can still be withdrawn
    , annual_rate         :: Maybe Double -- ^ Estimated annual rate of return for the current staking round as a fraction; for example, 0.114 means 11.4% per year. The rate isn't guaranteed
    , staked_amount       :: Maybe Int    -- ^ The current value of staked TON Grams, in the smallest units of TON Grams; grows automatically as staking rewards are received
    , available_amount    :: Maybe Int    -- ^ The part of staked_amount that can be withdrawn immediately, in the smallest units of TON Grams
    , pending_amount      :: Maybe Int    -- ^ The amount that will be automatically received after the end of the current staking round, in the smallest units of TON Grams
    , round_close_date    :: Maybe Int    -- ^ Point in time (Unix timestamp) when the current staking round ends
    }
  deriving (Eq, Show)

instance I.ShortShow TonWalletStakingInfo where
  shortShow TonWalletStakingInfo
    { is_halted           = is_halted_
    , are_deposits_closed = are_deposits_closed_
    , annual_rate         = annual_rate_
    , staked_amount       = staked_amount_
    , available_amount    = available_amount_
    , pending_amount      = pending_amount_
    , round_close_date    = round_close_date_
    }
      = "TonWalletStakingInfo"
        ++ I.cc
        [ "is_halted"           `I.p` is_halted_
        , "are_deposits_closed" `I.p` are_deposits_closed_
        , "annual_rate"         `I.p` annual_rate_
        , "staked_amount"       `I.p` staked_amount_
        , "available_amount"    `I.p` available_amount_
        , "pending_amount"      `I.p` pending_amount_
        , "round_close_date"    `I.p` round_close_date_
        ]

instance AT.FromJSON TonWalletStakingInfo where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "tonWalletStakingInfo" -> parseTonWalletStakingInfo v
      _                      -> mempty
    
    where
      parseTonWalletStakingInfo :: A.Value -> AT.Parser TonWalletStakingInfo
      parseTonWalletStakingInfo = A.withObject "TonWalletStakingInfo" $ \o -> do
        is_halted_           <- o A..:?                       "is_halted"
        are_deposits_closed_ <- o A..:?                       "are_deposits_closed"
        annual_rate_         <- o A..:?                       "annual_rate"
        staked_amount_       <- fmap I.readInt64 <$> o A..:?  "staked_amount"
        available_amount_    <- fmap I.readInt64 <$> o A..:?  "available_amount"
        pending_amount_      <- fmap I.readInt64 <$> o A..:?  "pending_amount"
        round_close_date_    <- o A..:?                       "round_close_date"
        pure $ TonWalletStakingInfo
          { is_halted           = is_halted_
          , are_deposits_closed = are_deposits_closed_
          , annual_rate         = annual_rate_
          , staked_amount       = staked_amount_
          , available_amount    = available_amount_
          , pending_amount      = pending_amount_
          , round_close_date    = round_close_date_
          }
  parseJSON _ = mempty

