module TD.Data.CommunityAdministrator
  (CommunityAdministrator(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.CommunityMemberStatus as CommunityMemberStatus

data CommunityAdministrator
  = CommunityAdministrator -- ^ Describes an administrator of a community
    { user_id :: Maybe Int                                         -- ^ Identifier of the user
    , status  :: Maybe CommunityMemberStatus.CommunityMemberStatus -- ^ Status of the user in the community; communityMemberStatusCreator or communityMemberStatusAdministrator
    }
  deriving (Eq, Show)

instance I.ShortShow CommunityAdministrator where
  shortShow CommunityAdministrator
    { user_id = user_id_
    , status  = status_
    }
      = "CommunityAdministrator"
        ++ I.cc
        [ "user_id" `I.p` user_id_
        , "status"  `I.p` status_
        ]

instance AT.FromJSON CommunityAdministrator where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "communityAdministrator" -> parseCommunityAdministrator v
      _                        -> mempty
    
    where
      parseCommunityAdministrator :: A.Value -> AT.Parser CommunityAdministrator
      parseCommunityAdministrator = A.withObject "CommunityAdministrator" $ \o -> do
        user_id_ <- o A..:?  "user_id"
        status_  <- o A..:?  "status"
        pure $ CommunityAdministrator
          { user_id = user_id_
          , status  = status_
          }
  parseJSON _ = mempty

