module TD.Query.GetGiftMintingUrl
  (GetGiftMintingUrl(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns a URL for minting an upgraded gift as an NFT on the TON blockchain; requires owner privileges for gifts owned by a chat. The user must have a valid temporary password; see createTemporaryPassword. Returns 'TD.Data.HttpUrl.HttpUrl'
data GetGiftMintingUrl
  = GetGiftMintingUrl
    { received_gift_id :: Maybe T.Text -- ^ Identifier of the gift
    }
  deriving (Eq, Show)

instance I.ShortShow GetGiftMintingUrl where
  shortShow
    GetGiftMintingUrl
      { received_gift_id = received_gift_id_
      }
        = "GetGiftMintingUrl"
          ++ I.cc
          [ "received_gift_id" `I.p` received_gift_id_
          ]

instance AT.ToJSON GetGiftMintingUrl where
  toJSON
    GetGiftMintingUrl
      { received_gift_id = received_gift_id_
      }
        = A.object
          [ "@type"            A..= AT.String "getGiftMintingUrl"
          , "received_gift_id" A..= received_gift_id_
          ]

