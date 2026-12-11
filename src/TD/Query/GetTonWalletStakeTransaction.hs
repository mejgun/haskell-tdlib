module TD.Query.GetTonWalletStakeTransaction
  (GetTonWalletStakeTransaction(..)
  , defaultGetTonWalletStakeTransaction
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns a transaction for staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking"). The staked amount is 1000000000 less than the amount attached to the transaction; the rest will be returned to the wallet. Returns 'TD.Data.TonWalletStakingTransaction.TonWalletStakingTransaction'
data GetTonWalletStakeTransaction
  = GetTonWalletStakeTransaction
    { amount    :: Maybe Int  -- ^ The amount to be attached to the transaction, in the smallest units of TON Grams; must be greater than 1000000000. Ignored if stake_all is true
    , stake_all :: Maybe Bool -- ^ Pass true to stake the whole balance of the wallet except the amount reserved for a future withdrawal
    }
  deriving (Eq, Show)

instance I.ShortShow GetTonWalletStakeTransaction where
  shortShow
    GetTonWalletStakeTransaction
      { amount    = amount_
      , stake_all = stake_all_
      }
        = "GetTonWalletStakeTransaction"
          ++ I.cc
          [ "amount"    `I.p` amount_
          , "stake_all" `I.p` stake_all_
          ]

instance AT.ToJSON GetTonWalletStakeTransaction where
  toJSON
    GetTonWalletStakeTransaction
      { amount    = amount_
      , stake_all = stake_all_
      }
        = A.object
          [ "@type"     A..= AT.String "getTonWalletStakeTransaction"
          , "amount"    A..= fmap I.writeInt64  amount_
          , "stake_all" A..= stake_all_
          ]

defaultGetTonWalletStakeTransaction :: GetTonWalletStakeTransaction
defaultGetTonWalletStakeTransaction =
  GetTonWalletStakeTransaction
    { amount    = Nothing
    , stake_all = Nothing
    }

