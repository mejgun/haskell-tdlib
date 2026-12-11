module TD.Query.GetCommunityAdministrators
  (GetCommunityAdministrators(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns the list of administrators of a community; requires administrator privileges in the community. Returns 'TD.Data.CommunityAdministrators.CommunityAdministrators'
data GetCommunityAdministrators
  = GetCommunityAdministrators
    { community_id :: Maybe Int -- ^ Identifier of the community
    }
  deriving (Eq, Show)

instance I.ShortShow GetCommunityAdministrators where
  shortShow
    GetCommunityAdministrators
      { community_id = community_id_
      }
        = "GetCommunityAdministrators"
          ++ I.cc
          [ "community_id" `I.p` community_id_
          ]

instance AT.ToJSON GetCommunityAdministrators where
  toJSON
    GetCommunityAdministrators
      { community_id = community_id_
      }
        = A.object
          [ "@type"        A..= AT.String "getCommunityAdministrators"
          , "community_id" A..= community_id_
          ]

