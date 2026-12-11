module TD.Data.CommunityAdministrators
  (CommunityAdministrators(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.CommunityAdministrator as CommunityAdministrator

data CommunityAdministrators
  = CommunityAdministrators -- ^ Represents a list of administrators of a community
    { administrators :: Maybe [CommunityAdministrator.CommunityAdministrator] -- ^ List of the administrators
    }
  deriving (Eq, Show)

instance I.ShortShow CommunityAdministrators where
  shortShow CommunityAdministrators
    { administrators = administrators_
    }
      = "CommunityAdministrators"
        ++ I.cc
        [ "administrators" `I.p` administrators_
        ]

instance AT.FromJSON CommunityAdministrators where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "communityAdministrators" -> parseCommunityAdministrators v
      _                         -> mempty
    
    where
      parseCommunityAdministrators :: A.Value -> AT.Parser CommunityAdministrators
      parseCommunityAdministrators = A.withObject "CommunityAdministrators" $ \o -> do
        administrators_ <- o A..:?  "administrators"
        pure $ CommunityAdministrators
          { administrators = administrators_
          }
  parseJSON _ = mempty

