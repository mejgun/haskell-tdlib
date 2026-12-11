module TD.Query.GetTonWalletStakingInfo
  (GetTonWalletStakingInfo(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns information about staking of TON Grams from the TON wallet of the current user; can be used only if getOption("can_use_ton_wallet_staking"). The information may be up to 2 minutes old. The method must be called again 3-5 seconds after a staking transaction is sent. Returns 'TD.Data.TonWalletStakingInfo.TonWalletStakingInfo'
data GetTonWalletStakingInfo
  = GetTonWalletStakingInfo
  deriving (Eq, Show)

instance I.ShortShow GetTonWalletStakingInfo where
  shortShow
    GetTonWalletStakingInfo
        = "GetTonWalletStakingInfo"

instance AT.ToJSON GetTonWalletStakingInfo where
  toJSON
    GetTonWalletStakingInfo
        = A.object
          [ "@type" A..= AT.String "getTonWalletStakingInfo"
          ]

