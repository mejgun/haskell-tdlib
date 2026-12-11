module TD.Data.CommunityBannedMember
  (CommunityBannedMember(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.MessageSender as MessageSender

data CommunityBannedMember
  = CommunityBannedMember -- ^ Describes a member banned in a community
    { member_id         :: Maybe MessageSender.MessageSender -- ^ Identifier of the banned member
    , banned_by_user_id :: Maybe Int                         -- ^ Identifier of the user who banned the member
    , ban_date          :: Maybe Int                         -- ^ Point in time (Unix timestamp) when the member was banned
    }
  deriving (Eq, Show)

instance I.ShortShow CommunityBannedMember where
  shortShow CommunityBannedMember
    { member_id         = member_id_
    , banned_by_user_id = banned_by_user_id_
    , ban_date          = ban_date_
    }
      = "CommunityBannedMember"
        ++ I.cc
        [ "member_id"         `I.p` member_id_
        , "banned_by_user_id" `I.p` banned_by_user_id_
        , "ban_date"          `I.p` ban_date_
        ]

instance AT.FromJSON CommunityBannedMember where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "communityBannedMember" -> parseCommunityBannedMember v
      _                       -> mempty
    
    where
      parseCommunityBannedMember :: A.Value -> AT.Parser CommunityBannedMember
      parseCommunityBannedMember = A.withObject "CommunityBannedMember" $ \o -> do
        member_id_         <- o A..:?  "member_id"
        banned_by_user_id_ <- o A..:?  "banned_by_user_id"
        ban_date_          <- o A..:?  "ban_date"
        pure $ CommunityBannedMember
          { member_id         = member_id_
          , banned_by_user_id = banned_by_user_id_
          , ban_date          = ban_date_
          }
  parseJSON _ = mempty

