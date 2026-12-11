module TD.Data.CallPacketRecoveryModel
  (CallPacketRecoveryModel(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.Document as Document

data CallPacketRecoveryModel
  = CallPacketRecoveryModel -- ^ Describes a model for recovery of lost packets in calls
    { version :: Maybe Int               -- ^ Version of the model
    , model   :: Maybe Document.Document -- ^ File with the model
    }
  deriving (Eq, Show)

instance I.ShortShow CallPacketRecoveryModel where
  shortShow CallPacketRecoveryModel
    { version = version_
    , model   = model_
    }
      = "CallPacketRecoveryModel"
        ++ I.cc
        [ "version" `I.p` version_
        , "model"   `I.p` model_
        ]

instance AT.FromJSON CallPacketRecoveryModel where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "callPacketRecoveryModel" -> parseCallPacketRecoveryModel v
      _                         -> mempty
    
    where
      parseCallPacketRecoveryModel :: A.Value -> AT.Parser CallPacketRecoveryModel
      parseCallPacketRecoveryModel = A.withObject "CallPacketRecoveryModel" $ \o -> do
        version_ <- o A..:?  "version"
        model_   <- o A..:?  "model"
        pure $ CallPacketRecoveryModel
          { version = version_
          , model   = model_
          }
  parseJSON _ = mempty

