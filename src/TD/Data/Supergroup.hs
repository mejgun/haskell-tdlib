module TD.Data.Supergroup
  (Supergroup(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.Usernames as Usernames
import qualified TD.Data.ChatMemberStatus as ChatMemberStatus
import qualified TD.Data.VerificationStatus as VerificationStatus
import qualified TD.Data.RestrictionInfo as RestrictionInfo
import qualified TD.Data.ActiveStoryState as ActiveStoryState

data Supergroup
  = Supergroup -- ^ Represents a supergroup or channel with zero or more members (subscribers in the case of channels)
    { _id                                   :: Maybe Int                                   -- ^ Supergroup or channel identifier
    , usernames                             :: Maybe Usernames.Usernames                   -- ^ Usernames of the supergroup or channel; may be null
    , date                                  :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the current user joined, or the point in time when the supergroup or channel was created, in case the user is not a member
    , status                                :: Maybe ChatMemberStatus.ChatMemberStatus     -- ^ Status of the current user in the supergroup or channel
    , member_count                          :: Maybe Int                                   -- ^ Number of members in the supergroup or channel; 0 if unknown. Currently, it is guaranteed to be known only if the supergroup or channel was received through getChatSimilarChats, getChatsToPostStories, getCreatedPublicChats, getGroupsInCommon, getInactiveSupergroupChats, getRecommendedChats, getSuitableDiscussionChats, getUserPrivacySettingRules, getVideoChatAvailableParticipants, searchPublicChats, or in chatFolderInviteLinkInfo.missing_chat_ids, or in userFullInfo.personal_chat_id, or for chats with messages or stories from publicForwards and foundStories
    , boost_level                           :: Maybe Int                                   -- ^ Approximate boost level for the chat
    , has_automatic_translation             :: Maybe Bool                                  -- ^ True, if automatic translation of messages is enabled in the channel
    , has_linked_chat                       :: Maybe Bool                                  -- ^ True, if the channel has a discussion group, or the supergroup is the designated discussion group for a channel
    , has_location                          :: Maybe Bool                                  -- ^ True, if the supergroup is connected to a location, i.e., the supergroup is a location-based supergroup
    , sign_messages                         :: Maybe Bool                                  -- ^ True, if messages sent to the channel contain the name of the sender. This field is only applicable to channels
    , show_message_sender                   :: Maybe Bool                                  -- ^ True, if messages sent to the channel have information about the sender user. This field is only applicable to channels
    , is_hidden_from_chat_lists             :: Maybe Bool                                  -- ^ True, if the channel isn't shown in chat lists because the current user joined it only for the newsfeed. This field is only applicable to channels
    , join_to_send_messages                 :: Maybe Bool                                  -- ^ True, if users need to join the supergroup before they can send messages. May be false only for discussion supergroups and channel direct messages groups
    , join_by_request                       :: Maybe Bool                                  -- ^ True, if all users directly joining the supergroup need to be approved by supergroup administrators
    , is_slow_mode_enabled                  :: Maybe Bool                                  -- ^ True, if the slow mode is enabled in the supergroup
    , is_channel                            :: Maybe Bool                                  -- ^ True, if the supergroup is a channel, which can have an unlimited number of subscribers, but only administrators can post there and see the list of subscribers
    , is_broadcast_group                    :: Maybe Bool                                  -- ^ True, if the supergroup is a broadcast group, i.e., only administrators can send messages and there is no limit on the number of members
    , is_forum                              :: Maybe Bool                                  -- ^ True, if the supergroup is a forum with topics
    , is_direct_messages_group              :: Maybe Bool                                  -- ^ True, if the supergroup is a direct messages group for a channel chat
    , is_administered_direct_messages_group :: Maybe Bool                                  -- ^ True, if the supergroup is a direct messages group for a channel chat that is administered by the current user
    , verification_status                   :: Maybe VerificationStatus.VerificationStatus -- ^ Information about the verification status of the supergroup or channel; may be null if none
    , has_direct_messages_group             :: Maybe Bool                                  -- ^ True, if the channel has a direct messages group
    , has_forum_tabs                        :: Maybe Bool                                  -- ^ True, if the supergroup is a forum whose topics are shown in the same way as in channel direct messages groups
    , has_forum_sidebar                     :: Maybe Bool                                  -- ^ True, if the supergroup is a forum whose topics are shown in a sidebar. If true, then has_forum_tabs is false
    , restriction_info                      :: Maybe RestrictionInfo.RestrictionInfo       -- ^ Information about the restrictions that must be applied to the corresponding supergroup or channel chat; may be null if none
    , paid_message_star_count               :: Maybe Int                                   -- ^ Number of Telegram Stars that must be paid by non-administrator users of the supergroup chat for each sent message
    , active_story_state                    :: Maybe ActiveStoryState.ActiveStoryState     -- ^ State of active stories of the supergroup or channel; may be null if there are no active stories
    }
  deriving (Eq, Show)

instance I.ShortShow Supergroup where
  shortShow Supergroup
    { _id                                   = _id_
    , usernames                             = usernames_
    , date                                  = date_
    , status                                = status_
    , member_count                          = member_count_
    , boost_level                           = boost_level_
    , has_automatic_translation             = has_automatic_translation_
    , has_linked_chat                       = has_linked_chat_
    , has_location                          = has_location_
    , sign_messages                         = sign_messages_
    , show_message_sender                   = show_message_sender_
    , is_hidden_from_chat_lists             = is_hidden_from_chat_lists_
    , join_to_send_messages                 = join_to_send_messages_
    , join_by_request                       = join_by_request_
    , is_slow_mode_enabled                  = is_slow_mode_enabled_
    , is_channel                            = is_channel_
    , is_broadcast_group                    = is_broadcast_group_
    , is_forum                              = is_forum_
    , is_direct_messages_group              = is_direct_messages_group_
    , is_administered_direct_messages_group = is_administered_direct_messages_group_
    , verification_status                   = verification_status_
    , has_direct_messages_group             = has_direct_messages_group_
    , has_forum_tabs                        = has_forum_tabs_
    , has_forum_sidebar                     = has_forum_sidebar_
    , restriction_info                      = restriction_info_
    , paid_message_star_count               = paid_message_star_count_
    , active_story_state                    = active_story_state_
    }
      = "Supergroup"
        ++ I.cc
        [ "_id"                                   `I.p` _id_
        , "usernames"                             `I.p` usernames_
        , "date"                                  `I.p` date_
        , "status"                                `I.p` status_
        , "member_count"                          `I.p` member_count_
        , "boost_level"                           `I.p` boost_level_
        , "has_automatic_translation"             `I.p` has_automatic_translation_
        , "has_linked_chat"                       `I.p` has_linked_chat_
        , "has_location"                          `I.p` has_location_
        , "sign_messages"                         `I.p` sign_messages_
        , "show_message_sender"                   `I.p` show_message_sender_
        , "is_hidden_from_chat_lists"             `I.p` is_hidden_from_chat_lists_
        , "join_to_send_messages"                 `I.p` join_to_send_messages_
        , "join_by_request"                       `I.p` join_by_request_
        , "is_slow_mode_enabled"                  `I.p` is_slow_mode_enabled_
        , "is_channel"                            `I.p` is_channel_
        , "is_broadcast_group"                    `I.p` is_broadcast_group_
        , "is_forum"                              `I.p` is_forum_
        , "is_direct_messages_group"              `I.p` is_direct_messages_group_
        , "is_administered_direct_messages_group" `I.p` is_administered_direct_messages_group_
        , "verification_status"                   `I.p` verification_status_
        , "has_direct_messages_group"             `I.p` has_direct_messages_group_
        , "has_forum_tabs"                        `I.p` has_forum_tabs_
        , "has_forum_sidebar"                     `I.p` has_forum_sidebar_
        , "restriction_info"                      `I.p` restriction_info_
        , "paid_message_star_count"               `I.p` paid_message_star_count_
        , "active_story_state"                    `I.p` active_story_state_
        ]

instance AT.FromJSON Supergroup where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "supergroup" -> parseSupergroup v
      _            -> mempty
    
    where
      parseSupergroup :: A.Value -> AT.Parser Supergroup
      parseSupergroup = A.withObject "Supergroup" $ \o -> do
        _id_                                   <- o A..:?  "id"
        usernames_                             <- o A..:?  "usernames"
        date_                                  <- o A..:?  "date"
        status_                                <- o A..:?  "status"
        member_count_                          <- o A..:?  "member_count"
        boost_level_                           <- o A..:?  "boost_level"
        has_automatic_translation_             <- o A..:?  "has_automatic_translation"
        has_linked_chat_                       <- o A..:?  "has_linked_chat"
        has_location_                          <- o A..:?  "has_location"
        sign_messages_                         <- o A..:?  "sign_messages"
        show_message_sender_                   <- o A..:?  "show_message_sender"
        is_hidden_from_chat_lists_             <- o A..:?  "is_hidden_from_chat_lists"
        join_to_send_messages_                 <- o A..:?  "join_to_send_messages"
        join_by_request_                       <- o A..:?  "join_by_request"
        is_slow_mode_enabled_                  <- o A..:?  "is_slow_mode_enabled"
        is_channel_                            <- o A..:?  "is_channel"
        is_broadcast_group_                    <- o A..:?  "is_broadcast_group"
        is_forum_                              <- o A..:?  "is_forum"
        is_direct_messages_group_              <- o A..:?  "is_direct_messages_group"
        is_administered_direct_messages_group_ <- o A..:?  "is_administered_direct_messages_group"
        verification_status_                   <- o A..:?  "verification_status"
        has_direct_messages_group_             <- o A..:?  "has_direct_messages_group"
        has_forum_tabs_                        <- o A..:?  "has_forum_tabs"
        has_forum_sidebar_                     <- o A..:?  "has_forum_sidebar"
        restriction_info_                      <- o A..:?  "restriction_info"
        paid_message_star_count_               <- o A..:?  "paid_message_star_count"
        active_story_state_                    <- o A..:?  "active_story_state"
        pure $ Supergroup
          { _id                                   = _id_
          , usernames                             = usernames_
          , date                                  = date_
          , status                                = status_
          , member_count                          = member_count_
          , boost_level                           = boost_level_
          , has_automatic_translation             = has_automatic_translation_
          , has_linked_chat                       = has_linked_chat_
          , has_location                          = has_location_
          , sign_messages                         = sign_messages_
          , show_message_sender                   = show_message_sender_
          , is_hidden_from_chat_lists             = is_hidden_from_chat_lists_
          , join_to_send_messages                 = join_to_send_messages_
          , join_by_request                       = join_by_request_
          , is_slow_mode_enabled                  = is_slow_mode_enabled_
          , is_channel                            = is_channel_
          , is_broadcast_group                    = is_broadcast_group_
          , is_forum                              = is_forum_
          , is_direct_messages_group              = is_direct_messages_group_
          , is_administered_direct_messages_group = is_administered_direct_messages_group_
          , verification_status                   = verification_status_
          , has_direct_messages_group             = has_direct_messages_group_
          , has_forum_tabs                        = has_forum_tabs_
          , has_forum_sidebar                     = has_forum_sidebar_
          , restriction_info                      = restriction_info_
          , paid_message_star_count               = paid_message_star_count_
          , active_story_state                    = active_story_state_
          }
  parseJSON _ = mempty

