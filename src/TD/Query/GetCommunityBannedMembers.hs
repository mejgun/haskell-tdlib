module TD.Query.GetCommunityBannedMembers
  (GetCommunityBannedMembers(..)
  , defaultGetCommunityBannedMembers
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns members banned in a community; requires can_ban_members administrator right in the community. Returns 'TD.Data.CommunityBannedMembers.CommunityBannedMembers'
data GetCommunityBannedMembers
  = GetCommunityBannedMembers
    { community_id :: Maybe Int    -- ^ Identifier of the community
    , query        :: Maybe T.Text -- ^ Query to search for
    , offset       :: Maybe Int    -- ^ Number of members to skip
    , limit        :: Maybe Int    -- ^ The maximum number of members to be returned; up to 200
    }
  deriving (Eq, Show)

instance I.ShortShow GetCommunityBannedMembers where
  shortShow
    GetCommunityBannedMembers
      { community_id = community_id_
      , query        = query_
      , offset       = offset_
      , limit        = limit_
      }
        = "GetCommunityBannedMembers"
          ++ I.cc
          [ "community_id" `I.p` community_id_
          , "query"        `I.p` query_
          , "offset"       `I.p` offset_
          , "limit"        `I.p` limit_
          ]

instance AT.ToJSON GetCommunityBannedMembers where
  toJSON
    GetCommunityBannedMembers
      { community_id = community_id_
      , query        = query_
      , offset       = offset_
      , limit        = limit_
      }
        = A.object
          [ "@type"        A..= AT.String "getCommunityBannedMembers"
          , "community_id" A..= community_id_
          , "query"        A..= query_
          , "offset"       A..= offset_
          , "limit"        A..= limit_
          ]

defaultGetCommunityBannedMembers :: GetCommunityBannedMembers
defaultGetCommunityBannedMembers =
  GetCommunityBannedMembers
    { community_id = Nothing
    , query        = Nothing
    , offset       = Nothing
    , limit        = Nothing
    }

