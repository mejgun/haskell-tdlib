module TD.Data.CommunityBannedMembers
  (CommunityBannedMembers(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.CommunityBannedMember as CommunityBannedMember

data CommunityBannedMembers
  = CommunityBannedMembers -- ^ Represents a list of members banned in a community
    { total_count :: Maybe Int                                           -- ^ Approximate total number of banned members found
    , members     :: Maybe [CommunityBannedMember.CommunityBannedMember] -- ^ List of the banned members
    }
  deriving (Eq, Show)

instance I.ShortShow CommunityBannedMembers where
  shortShow CommunityBannedMembers
    { total_count = total_count_
    , members     = members_
    }
      = "CommunityBannedMembers"
        ++ I.cc
        [ "total_count" `I.p` total_count_
        , "members"     `I.p` members_
        ]

instance AT.FromJSON CommunityBannedMembers where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "communityBannedMembers" -> parseCommunityBannedMembers v
      _                        -> mempty
    
    where
      parseCommunityBannedMembers :: A.Value -> AT.Parser CommunityBannedMembers
      parseCommunityBannedMembers = A.withObject "CommunityBannedMembers" $ \o -> do
        total_count_ <- o A..:?  "total_count"
        members_     <- o A..:?  "members"
        pure $ CommunityBannedMembers
          { total_count = total_count_
          , members     = members_
          }
  parseJSON _ = mempty

