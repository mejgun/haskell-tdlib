module TD.Query.WithdrawGrams
  (WithdrawGrams(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Withdraws all available TON Grams of the current user directly to the TON wallet of the current user, which is created automatically if the user has no wallet yet. The user must have a valid temporary password; see createTemporaryPassword. If the wallet is being created, then the request fails with the error "WALLET_CREATING" and must be repeated later. The withdrawal is completed only after the transaction is confirmed on the TON blockchain. Returns 'TD.Data.Ok.Ok'
data WithdrawGrams
  = WithdrawGrams
  deriving (Eq, Show)

instance I.ShortShow WithdrawGrams where
  shortShow
    WithdrawGrams
        = "WithdrawGrams"

instance AT.ToJSON WithdrawGrams where
  toJSON
    WithdrawGrams
        = A.object
          [ "@type" A..= AT.String "withdrawGrams"
          ]

