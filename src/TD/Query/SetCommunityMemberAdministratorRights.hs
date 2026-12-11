module TD.Query.SetCommunityMemberAdministratorRights
  (SetCommunityMemberAdministratorRights(..)
  , defaultSetCommunityMemberAdministratorRights
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.CommunityAdministratorRights as CommunityAdministratorRights

-- | Changes administrator rights of a user in a community; requires can_promote_members administrator right in the community. Returns 'TD.Data.Ok.Ok'
data SetCommunityMemberAdministratorRights
  = SetCommunityMemberAdministratorRights
    { community_id :: Maybe Int                                                       -- ^ Identifier of the community
    , user_id      :: Maybe Int                                                       -- ^ Identifier of the user
    , rights       :: Maybe CommunityAdministratorRights.CommunityAdministratorRights -- ^ New administrator rights of the user; pass null or rights with all fields set to false to demote the user
    }
  deriving (Eq, Show)

instance I.ShortShow SetCommunityMemberAdministratorRights where
  shortShow
    SetCommunityMemberAdministratorRights
      { community_id = community_id_
      , user_id      = user_id_
      , rights       = rights_
      }
        = "SetCommunityMemberAdministratorRights"
          ++ I.cc
          [ "community_id" `I.p` community_id_
          , "user_id"      `I.p` user_id_
          , "rights"       `I.p` rights_
          ]

instance AT.ToJSON SetCommunityMemberAdministratorRights where
  toJSON
    SetCommunityMemberAdministratorRights
      { community_id = community_id_
      , user_id      = user_id_
      , rights       = rights_
      }
        = A.object
          [ "@type"        A..= AT.String "setCommunityMemberAdministratorRights"
          , "community_id" A..= community_id_
          , "user_id"      A..= user_id_
          , "rights"       A..= rights_
          ]

defaultSetCommunityMemberAdministratorRights :: SetCommunityMemberAdministratorRights
defaultSetCommunityMemberAdministratorRights =
  SetCommunityMemberAdministratorRights
    { community_id = Nothing
    , user_id      = Nothing
    , rights       = Nothing
    }

