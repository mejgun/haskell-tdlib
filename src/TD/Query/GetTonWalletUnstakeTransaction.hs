module TD.Query.GetTonWalletUnstakeTransaction
  (GetTonWalletUnstakeTransaction(..)
  , defaultGetTonWalletUnstakeTransaction
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns a transaction for withdrawal of staked TON Grams to the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking"). The withdrawn TON Grams are either received immediately or added to tonWalletStakingInfo.pending_amount and received automatically after the end of the current staking round. Returns 'TD.Data.TonWalletStakingTransaction.TonWalletStakingTransaction'
data GetTonWalletUnstakeTransaction
  = GetTonWalletUnstakeTransaction
    { amount       :: Maybe Int  -- ^ The amount to withdraw, in the smallest units of TON Grams. Ignored if withdraw_all is true
    , withdraw_all :: Maybe Bool -- ^ Pass true to withdraw all staked TON Grams
    }
  deriving (Eq, Show)

instance I.ShortShow GetTonWalletUnstakeTransaction where
  shortShow
    GetTonWalletUnstakeTransaction
      { amount       = amount_
      , withdraw_all = withdraw_all_
      }
        = "GetTonWalletUnstakeTransaction"
          ++ I.cc
          [ "amount"       `I.p` amount_
          , "withdraw_all" `I.p` withdraw_all_
          ]

instance AT.ToJSON GetTonWalletUnstakeTransaction where
  toJSON
    GetTonWalletUnstakeTransaction
      { amount       = amount_
      , withdraw_all = withdraw_all_
      }
        = A.object
          [ "@type"        A..= AT.String "getTonWalletUnstakeTransaction"
          , "amount"       A..= fmap I.writeInt64  amount_
          , "withdraw_all" A..= withdraw_all_
          ]

defaultGetTonWalletUnstakeTransaction :: GetTonWalletUnstakeTransaction
defaultGetTonWalletUnstakeTransaction =
  GetTonWalletUnstakeTransaction
    { amount       = Nothing
    , withdraw_all = Nothing
    }

