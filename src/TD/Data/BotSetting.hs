module TD.Data.BotSetting
  (BotSetting(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.BotCallbackQueryMode as BotCallbackQueryMode

-- | Describes a setting of a bot
data BotSetting
  = BotSettingIsInline -- ^ A setting for managing whether the bot supports inline queries
    { is_inline :: Maybe Bool -- ^ True, if the bot supports inline queries
    }
  | BotSettingInlineQueryPlaceholder -- ^ A setting for managing the placeholder for inline queries to the bot
    { placeholder :: Maybe T.Text -- ^ Placeholder for inline queries (displayed in the application input field); pass an empty string to use the default placeholder
    }
  | BotSettingNeedLocation -- ^ A setting for managing whether the location of the user is expected to be sent with every inline query to the bot
    { need_location :: Maybe Bool -- ^ True, if the location of the user is expected to be sent with every inline query to the bot
    }
  | BotSettingInlineFeedback -- ^ A setting for managing the share of chosen inline query results that are received by the bot in updateNewChosenInlineResult
    { share_denominator :: Maybe Int -- ^ Denominator of the share of chosen inline query results that are received by the bot; the bot receives 1 out of share_denominator chosen results. Must be one of 1, 10, 100, or 1000; pass 0 to stop receiving chosen inline query results
    }
  | BotSettingCanJoinGroups -- ^ A setting for managing whether the bot can be invited to basic group and supergroup chats
    { can_join_groups :: Maybe Bool -- ^ True, if the bot can be invited to basic group and supergroup chats
    }
  | BotSettingCanReadAllGroupMessages -- ^ A setting for managing whether the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
    { can_read_all_group_messages :: Maybe Bool -- ^ True, if the bot can read all messages in basic group or supergroup chats and not just those addressed to the bot
    }
  | BotSettingCanConnectToBusiness -- ^ A setting for managing whether the bot supports connection to user accounts for chat automation
    { can_connect_to_business :: Maybe Bool -- ^ True, if the bot supports connection to user accounts for chat automation
    }
  | BotSettingCanManageBots -- ^ A setting for managing whether the bot can manage other bots
    { can_manage_bots :: Maybe Bool -- ^ True, if the bot can manage other bots
    }
  | BotSettingSupportsGuestQueries -- ^ A setting for managing whether the bot can be queried by username from any non-secret chat
    { supports_guest_queries :: Maybe Bool -- ^ True, if the bot can be queried by username from any non-secret chat
    }
  | BotSettingIsGuard -- ^ A setting for managing whether the bot can be set as a guard bot in supergroup chats
    { is_guard :: Maybe Bool -- ^ True, if the bot can be set as a guard bot in supergroup chats
    }
  | BotSettingHasTopics -- ^ A setting for managing whether the bot has topics
    { has_topics :: Maybe Bool -- ^ True, if the bot has topics
    }
  | BotSettingAllowsUsersToCreateTopics -- ^ A setting for managing whether users can create and delete topics in the chat with the bot
    { allows_users_to_create_topics :: Maybe Bool -- ^ True, if users can create and delete topics in the chat with the bot
    }
  | BotSettingHasTopicSidebar -- ^ A setting for managing whether topics of the bot are shown in a sidebar
    { has_topic_sidebar :: Maybe Bool -- ^ True, if the bot has topics, which are shown in a sidebar
    }
  | BotSettingCanCommunicateWithBots -- ^ A setting for managing whether the bot can communicate with other bots in groups, private chats, and through business accounts
    { can_communicate_with_bots :: Maybe Bool -- ^ True, if the bot can communicate with other bots in groups, private chats, and through business accounts
    }
  | BotSettingCallbackQueryMode -- ^ A setting for managing how callback queries are received by the bot
    { mode :: Maybe BotCallbackQueryMode.BotCallbackQueryMode -- ^ The new mode
    }
  deriving (Eq, Show)

instance I.ShortShow BotSetting where
  shortShow BotSettingIsInline
    { is_inline = is_inline_
    }
      = "BotSettingIsInline"
        ++ I.cc
        [ "is_inline" `I.p` is_inline_
        ]
  shortShow BotSettingInlineQueryPlaceholder
    { placeholder = placeholder_
    }
      = "BotSettingInlineQueryPlaceholder"
        ++ I.cc
        [ "placeholder" `I.p` placeholder_
        ]
  shortShow BotSettingNeedLocation
    { need_location = need_location_
    }
      = "BotSettingNeedLocation"
        ++ I.cc
        [ "need_location" `I.p` need_location_
        ]
  shortShow BotSettingInlineFeedback
    { share_denominator = share_denominator_
    }
      = "BotSettingInlineFeedback"
        ++ I.cc
        [ "share_denominator" `I.p` share_denominator_
        ]
  shortShow BotSettingCanJoinGroups
    { can_join_groups = can_join_groups_
    }
      = "BotSettingCanJoinGroups"
        ++ I.cc
        [ "can_join_groups" `I.p` can_join_groups_
        ]
  shortShow BotSettingCanReadAllGroupMessages
    { can_read_all_group_messages = can_read_all_group_messages_
    }
      = "BotSettingCanReadAllGroupMessages"
        ++ I.cc
        [ "can_read_all_group_messages" `I.p` can_read_all_group_messages_
        ]
  shortShow BotSettingCanConnectToBusiness
    { can_connect_to_business = can_connect_to_business_
    }
      = "BotSettingCanConnectToBusiness"
        ++ I.cc
        [ "can_connect_to_business" `I.p` can_connect_to_business_
        ]
  shortShow BotSettingCanManageBots
    { can_manage_bots = can_manage_bots_
    }
      = "BotSettingCanManageBots"
        ++ I.cc
        [ "can_manage_bots" `I.p` can_manage_bots_
        ]
  shortShow BotSettingSupportsGuestQueries
    { supports_guest_queries = supports_guest_queries_
    }
      = "BotSettingSupportsGuestQueries"
        ++ I.cc
        [ "supports_guest_queries" `I.p` supports_guest_queries_
        ]
  shortShow BotSettingIsGuard
    { is_guard = is_guard_
    }
      = "BotSettingIsGuard"
        ++ I.cc
        [ "is_guard" `I.p` is_guard_
        ]
  shortShow BotSettingHasTopics
    { has_topics = has_topics_
    }
      = "BotSettingHasTopics"
        ++ I.cc
        [ "has_topics" `I.p` has_topics_
        ]
  shortShow BotSettingAllowsUsersToCreateTopics
    { allows_users_to_create_topics = allows_users_to_create_topics_
    }
      = "BotSettingAllowsUsersToCreateTopics"
        ++ I.cc
        [ "allows_users_to_create_topics" `I.p` allows_users_to_create_topics_
        ]
  shortShow BotSettingHasTopicSidebar
    { has_topic_sidebar = has_topic_sidebar_
    }
      = "BotSettingHasTopicSidebar"
        ++ I.cc
        [ "has_topic_sidebar" `I.p` has_topic_sidebar_
        ]
  shortShow BotSettingCanCommunicateWithBots
    { can_communicate_with_bots = can_communicate_with_bots_
    }
      = "BotSettingCanCommunicateWithBots"
        ++ I.cc
        [ "can_communicate_with_bots" `I.p` can_communicate_with_bots_
        ]
  shortShow BotSettingCallbackQueryMode
    { mode = mode_
    }
      = "BotSettingCallbackQueryMode"
        ++ I.cc
        [ "mode" `I.p` mode_
        ]

instance AT.FromJSON BotSetting where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "botSettingIsInline"                  -> parseBotSettingIsInline v
      "botSettingInlineQueryPlaceholder"    -> parseBotSettingInlineQueryPlaceholder v
      "botSettingNeedLocation"              -> parseBotSettingNeedLocation v
      "botSettingInlineFeedback"            -> parseBotSettingInlineFeedback v
      "botSettingCanJoinGroups"             -> parseBotSettingCanJoinGroups v
      "botSettingCanReadAllGroupMessages"   -> parseBotSettingCanReadAllGroupMessages v
      "botSettingCanConnectToBusiness"      -> parseBotSettingCanConnectToBusiness v
      "botSettingCanManageBots"             -> parseBotSettingCanManageBots v
      "botSettingSupportsGuestQueries"      -> parseBotSettingSupportsGuestQueries v
      "botSettingIsGuard"                   -> parseBotSettingIsGuard v
      "botSettingHasTopics"                 -> parseBotSettingHasTopics v
      "botSettingAllowsUsersToCreateTopics" -> parseBotSettingAllowsUsersToCreateTopics v
      "botSettingHasTopicSidebar"           -> parseBotSettingHasTopicSidebar v
      "botSettingCanCommunicateWithBots"    -> parseBotSettingCanCommunicateWithBots v
      "botSettingCallbackQueryMode"         -> parseBotSettingCallbackQueryMode v
      _                                     -> mempty
    
    where
      parseBotSettingIsInline :: A.Value -> AT.Parser BotSetting
      parseBotSettingIsInline = A.withObject "BotSettingIsInline" $ \o -> do
        is_inline_ <- o A..:?  "is_inline"
        pure $ BotSettingIsInline
          { is_inline = is_inline_
          }
      parseBotSettingInlineQueryPlaceholder :: A.Value -> AT.Parser BotSetting
      parseBotSettingInlineQueryPlaceholder = A.withObject "BotSettingInlineQueryPlaceholder" $ \o -> do
        placeholder_ <- o A..:?  "placeholder"
        pure $ BotSettingInlineQueryPlaceholder
          { placeholder = placeholder_
          }
      parseBotSettingNeedLocation :: A.Value -> AT.Parser BotSetting
      parseBotSettingNeedLocation = A.withObject "BotSettingNeedLocation" $ \o -> do
        need_location_ <- o A..:?  "need_location"
        pure $ BotSettingNeedLocation
          { need_location = need_location_
          }
      parseBotSettingInlineFeedback :: A.Value -> AT.Parser BotSetting
      parseBotSettingInlineFeedback = A.withObject "BotSettingInlineFeedback" $ \o -> do
        share_denominator_ <- o A..:?  "share_denominator"
        pure $ BotSettingInlineFeedback
          { share_denominator = share_denominator_
          }
      parseBotSettingCanJoinGroups :: A.Value -> AT.Parser BotSetting
      parseBotSettingCanJoinGroups = A.withObject "BotSettingCanJoinGroups" $ \o -> do
        can_join_groups_ <- o A..:?  "can_join_groups"
        pure $ BotSettingCanJoinGroups
          { can_join_groups = can_join_groups_
          }
      parseBotSettingCanReadAllGroupMessages :: A.Value -> AT.Parser BotSetting
      parseBotSettingCanReadAllGroupMessages = A.withObject "BotSettingCanReadAllGroupMessages" $ \o -> do
        can_read_all_group_messages_ <- o A..:?  "can_read_all_group_messages"
        pure $ BotSettingCanReadAllGroupMessages
          { can_read_all_group_messages = can_read_all_group_messages_
          }
      parseBotSettingCanConnectToBusiness :: A.Value -> AT.Parser BotSetting
      parseBotSettingCanConnectToBusiness = A.withObject "BotSettingCanConnectToBusiness" $ \o -> do
        can_connect_to_business_ <- o A..:?  "can_connect_to_business"
        pure $ BotSettingCanConnectToBusiness
          { can_connect_to_business = can_connect_to_business_
          }
      parseBotSettingCanManageBots :: A.Value -> AT.Parser BotSetting
      parseBotSettingCanManageBots = A.withObject "BotSettingCanManageBots" $ \o -> do
        can_manage_bots_ <- o A..:?  "can_manage_bots"
        pure $ BotSettingCanManageBots
          { can_manage_bots = can_manage_bots_
          }
      parseBotSettingSupportsGuestQueries :: A.Value -> AT.Parser BotSetting
      parseBotSettingSupportsGuestQueries = A.withObject "BotSettingSupportsGuestQueries" $ \o -> do
        supports_guest_queries_ <- o A..:?  "supports_guest_queries"
        pure $ BotSettingSupportsGuestQueries
          { supports_guest_queries = supports_guest_queries_
          }
      parseBotSettingIsGuard :: A.Value -> AT.Parser BotSetting
      parseBotSettingIsGuard = A.withObject "BotSettingIsGuard" $ \o -> do
        is_guard_ <- o A..:?  "is_guard"
        pure $ BotSettingIsGuard
          { is_guard = is_guard_
          }
      parseBotSettingHasTopics :: A.Value -> AT.Parser BotSetting
      parseBotSettingHasTopics = A.withObject "BotSettingHasTopics" $ \o -> do
        has_topics_ <- o A..:?  "has_topics"
        pure $ BotSettingHasTopics
          { has_topics = has_topics_
          }
      parseBotSettingAllowsUsersToCreateTopics :: A.Value -> AT.Parser BotSetting
      parseBotSettingAllowsUsersToCreateTopics = A.withObject "BotSettingAllowsUsersToCreateTopics" $ \o -> do
        allows_users_to_create_topics_ <- o A..:?  "allows_users_to_create_topics"
        pure $ BotSettingAllowsUsersToCreateTopics
          { allows_users_to_create_topics = allows_users_to_create_topics_
          }
      parseBotSettingHasTopicSidebar :: A.Value -> AT.Parser BotSetting
      parseBotSettingHasTopicSidebar = A.withObject "BotSettingHasTopicSidebar" $ \o -> do
        has_topic_sidebar_ <- o A..:?  "has_topic_sidebar"
        pure $ BotSettingHasTopicSidebar
          { has_topic_sidebar = has_topic_sidebar_
          }
      parseBotSettingCanCommunicateWithBots :: A.Value -> AT.Parser BotSetting
      parseBotSettingCanCommunicateWithBots = A.withObject "BotSettingCanCommunicateWithBots" $ \o -> do
        can_communicate_with_bots_ <- o A..:?  "can_communicate_with_bots"
        pure $ BotSettingCanCommunicateWithBots
          { can_communicate_with_bots = can_communicate_with_bots_
          }
      parseBotSettingCallbackQueryMode :: A.Value -> AT.Parser BotSetting
      parseBotSettingCallbackQueryMode = A.withObject "BotSettingCallbackQueryMode" $ \o -> do
        mode_ <- o A..:?  "mode"
        pure $ BotSettingCallbackQueryMode
          { mode = mode_
          }
  parseJSON _ = mempty

instance AT.ToJSON BotSetting where
  toJSON BotSettingIsInline
    { is_inline = is_inline_
    }
      = A.object
        [ "@type"     A..= AT.String "botSettingIsInline"
        , "is_inline" A..= is_inline_
        ]
  toJSON BotSettingInlineQueryPlaceholder
    { placeholder = placeholder_
    }
      = A.object
        [ "@type"       A..= AT.String "botSettingInlineQueryPlaceholder"
        , "placeholder" A..= placeholder_
        ]
  toJSON BotSettingNeedLocation
    { need_location = need_location_
    }
      = A.object
        [ "@type"         A..= AT.String "botSettingNeedLocation"
        , "need_location" A..= need_location_
        ]
  toJSON BotSettingInlineFeedback
    { share_denominator = share_denominator_
    }
      = A.object
        [ "@type"             A..= AT.String "botSettingInlineFeedback"
        , "share_denominator" A..= share_denominator_
        ]
  toJSON BotSettingCanJoinGroups
    { can_join_groups = can_join_groups_
    }
      = A.object
        [ "@type"           A..= AT.String "botSettingCanJoinGroups"
        , "can_join_groups" A..= can_join_groups_
        ]
  toJSON BotSettingCanReadAllGroupMessages
    { can_read_all_group_messages = can_read_all_group_messages_
    }
      = A.object
        [ "@type"                       A..= AT.String "botSettingCanReadAllGroupMessages"
        , "can_read_all_group_messages" A..= can_read_all_group_messages_
        ]
  toJSON BotSettingCanConnectToBusiness
    { can_connect_to_business = can_connect_to_business_
    }
      = A.object
        [ "@type"                   A..= AT.String "botSettingCanConnectToBusiness"
        , "can_connect_to_business" A..= can_connect_to_business_
        ]
  toJSON BotSettingCanManageBots
    { can_manage_bots = can_manage_bots_
    }
      = A.object
        [ "@type"           A..= AT.String "botSettingCanManageBots"
        , "can_manage_bots" A..= can_manage_bots_
        ]
  toJSON BotSettingSupportsGuestQueries
    { supports_guest_queries = supports_guest_queries_
    }
      = A.object
        [ "@type"                  A..= AT.String "botSettingSupportsGuestQueries"
        , "supports_guest_queries" A..= supports_guest_queries_
        ]
  toJSON BotSettingIsGuard
    { is_guard = is_guard_
    }
      = A.object
        [ "@type"    A..= AT.String "botSettingIsGuard"
        , "is_guard" A..= is_guard_
        ]
  toJSON BotSettingHasTopics
    { has_topics = has_topics_
    }
      = A.object
        [ "@type"      A..= AT.String "botSettingHasTopics"
        , "has_topics" A..= has_topics_
        ]
  toJSON BotSettingAllowsUsersToCreateTopics
    { allows_users_to_create_topics = allows_users_to_create_topics_
    }
      = A.object
        [ "@type"                         A..= AT.String "botSettingAllowsUsersToCreateTopics"
        , "allows_users_to_create_topics" A..= allows_users_to_create_topics_
        ]
  toJSON BotSettingHasTopicSidebar
    { has_topic_sidebar = has_topic_sidebar_
    }
      = A.object
        [ "@type"             A..= AT.String "botSettingHasTopicSidebar"
        , "has_topic_sidebar" A..= has_topic_sidebar_
        ]
  toJSON BotSettingCanCommunicateWithBots
    { can_communicate_with_bots = can_communicate_with_bots_
    }
      = A.object
        [ "@type"                     A..= AT.String "botSettingCanCommunicateWithBots"
        , "can_communicate_with_bots" A..= can_communicate_with_bots_
        ]
  toJSON BotSettingCallbackQueryMode
    { mode = mode_
    }
      = A.object
        [ "@type" A..= AT.String "botSettingCallbackQueryMode"
        , "mode"  A..= mode_
        ]

