module TD.Query.GetCallPacketRecoveryModel
  (GetCallPacketRecoveryModel(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns a model for recovery of lost packets in calls. Returns 'TD.Data.CallPacketRecoveryModel.CallPacketRecoveryModel'
data GetCallPacketRecoveryModel
  = GetCallPacketRecoveryModel
    { version :: Maybe Int -- ^ Version of the model supported by the application; currently, 1 can be passed
    }
  deriving (Eq, Show)

instance I.ShortShow GetCallPacketRecoveryModel where
  shortShow
    GetCallPacketRecoveryModel
      { version = version_
      }
        = "GetCallPacketRecoveryModel"
          ++ I.cc
          [ "version" `I.p` version_
          ]

instance AT.ToJSON GetCallPacketRecoveryModel where
  toJSON
    GetCallPacketRecoveryModel
      { version = version_
      }
        = A.object
          [ "@type"   A..= AT.String "getCallPacketRecoveryModel"
          , "version" A..= version_
          ]

