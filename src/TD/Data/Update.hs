module TD.Data.Update
  (Update(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.AuthorizationState as AuthorizationState
import qualified TD.Data.Message as Message
import qualified TD.Data.Error as Error
import qualified TD.Data.MessageContent as MessageContent
import qualified TD.Data.EphemeralMessageContent as EphemeralMessageContent
import qualified TD.Data.ReplyMarkup as ReplyMarkup
import qualified TD.Data.MessageInteractionInfo as MessageInteractionInfo
import qualified TD.Data.UnreadReaction as UnreadReaction
import qualified TD.Data.FactCheck as FactCheck
import qualified TD.Data.SuggestedPostInfo as SuggestedPostInfo
import qualified TD.Data.Chat as Chat
import qualified Data.Text as T
import qualified TD.Data.ChatPhotoInfo as ChatPhotoInfo
import qualified TD.Data.UpgradedGiftColors as UpgradedGiftColors
import qualified TD.Data.ChatPermissions as ChatPermissions
import qualified TD.Data.ChatPosition as ChatPosition
import qualified TD.Data.ChatList as ChatList
import qualified TD.Data.ChatActionBar as ChatActionBar
import qualified TD.Data.BusinessBotManageBar as BusinessBotManageBar
import qualified TD.Data.ChatAvailableReactions as ChatAvailableReactions
import qualified TD.Data.DraftMessage as DraftMessage
import qualified TD.Data.TextCompositionParameters as TextCompositionParameters
import qualified TD.Data.EmojiStatus as EmojiStatus
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.ChatNotificationSettings as ChatNotificationSettings
import qualified TD.Data.ChatJoinRequestsInfo as ChatJoinRequestsInfo
import qualified TD.Data.ChatBackground as ChatBackground
import qualified TD.Data.ChatTheme as ChatTheme
import qualified TD.Data.VideoChat as VideoChat
import qualified TD.Data.BlockList as BlockList
import qualified TD.Data.ChatFolderInfo as ChatFolderInfo
import qualified TD.Data.NewsfeedPosition as NewsfeedPosition
import qualified TD.Data.SavedMessagesTopic as SavedMessagesTopic
import qualified TD.Data.DirectMessagesChatTopic as DirectMessagesChatTopic
import qualified TD.Data.MessageTopic as MessageTopic
import qualified TD.Data.QuickReplyShortcut as QuickReplyShortcut
import qualified TD.Data.QuickReplyMessage as QuickReplyMessage
import qualified TD.Data.WelcomeMessage as WelcomeMessage
import qualified TD.Data.ForumTopicInfo as ForumTopicInfo
import qualified TD.Data.NotificationSettingsScope as NotificationSettingsScope
import qualified TD.Data.ScopeNotificationSettings as ScopeNotificationSettings
import qualified TD.Data.ReactionNotificationSettings as ReactionNotificationSettings
import qualified TD.Data.Notification as Notification
import qualified TD.Data.NotificationGroupType as NotificationGroupType
import qualified TD.Data.NotificationGroup as NotificationGroup
import qualified TD.Data.ChatAction as ChatAction
import qualified TD.Data.Community as Community
import qualified TD.Data.UserStatus as UserStatus
import qualified TD.Data.User as User
import qualified TD.Data.BasicGroup as BasicGroup
import qualified TD.Data.Supergroup as Supergroup
import qualified TD.Data.SecretChat as SecretChat
import qualified TD.Data.UserFullInfo as UserFullInfo
import qualified TD.Data.BasicGroupFullInfo as BasicGroupFullInfo
import qualified TD.Data.SupergroupFullInfo as SupergroupFullInfo
import qualified TD.Data.CommunityFullInfo as CommunityFullInfo
import qualified TD.Data.File as File
import qualified TD.Data.FileDownload as FileDownload
import qualified TD.Data.DownloadedFileCounts as DownloadedFileCounts
import qualified TD.Data.Call as Call
import qualified TD.Data.GroupCall as GroupCall
import qualified TD.Data.GroupCallParticipant as GroupCallParticipant
import qualified TD.Data.GroupCallMessage as GroupCallMessage
import qualified TD.Data.LiveStoryDonors as LiveStoryDonors
import qualified Data.ByteString as BS
import qualified TD.Data.GiftAuctionState as GiftAuctionState
import qualified TD.Data.UserPrivacySetting as UserPrivacySetting
import qualified TD.Data.UserPrivacySettingRules as UserPrivacySettingRules
import qualified TD.Data.ChatJoinRequestResult as ChatJoinRequestResult
import qualified TD.Data.Story as Story
import qualified TD.Data.CanPostStoryResult as CanPostStoryResult
import qualified TD.Data.ChatActiveStories as ChatActiveStories
import qualified TD.Data.StoryList as StoryList
import qualified TD.Data.OptionValue as OptionValue
import qualified TD.Data.StickerSet as StickerSet
import qualified TD.Data.StickerType as StickerType
import qualified TD.Data.TrendingStickerSets as TrendingStickerSets
import qualified TD.Data.Background as Background
import qualified TD.Data.EmojiChatTheme as EmojiChatTheme
import qualified TD.Data.AccentColor as AccentColor
import qualified TD.Data.ProfileAccentColor as ProfileAccentColor
import qualified TD.Data.WebBrowserSettings as WebBrowserSettings
import qualified TD.Data.LanguagePackString as LanguagePackString
import qualified TD.Data.ConnectionState as ConnectionState
import qualified TD.Data.WebProxyCarrier as WebProxyCarrier
import qualified TD.Data.AgeVerificationParameters as AgeVerificationParameters
import qualified TD.Data.TermsOfService as TermsOfService
import qualified TD.Data.UnconfirmedSession as UnconfirmedSession
import qualified TD.Data.AttachmentMenuBot as AttachmentMenuBot
import qualified TD.Data.ReactionType as ReactionType
import qualified TD.Data.PaidReactionType as PaidReactionType
import qualified TD.Data.SavedMessagesTags as SavedMessagesTags
import qualified TD.Data.StarAmount as StarAmount
import qualified TD.Data.TonWalletState as TonWalletState
import qualified TD.Data.TonWalletGaslessTransfersInfo as TonWalletGaslessTransfersInfo
import qualified TD.Data.TonConnectSession as TonConnectSession
import qualified TD.Data.ChatRevenueAmount as ChatRevenueAmount
import qualified TD.Data.StarRevenueStatus as StarRevenueStatus
import qualified TD.Data.GramRevenueStatus as GramRevenueStatus
import qualified TD.Data.GroupCallMessageLevel as GroupCallMessageLevel
import qualified TD.Data.StakeDiceState as StakeDiceState
import qualified TD.Data.Sticker as Sticker
import qualified TD.Data.TextCompositionStyle as TextCompositionStyle
import qualified TD.Data.SuggestedAction as SuggestedAction
import qualified TD.Data.CloseBirthdayUser as CloseBirthdayUser
import qualified TD.Data.AutosaveSettingsScope as AutosaveSettingsScope
import qualified TD.Data.ScopeAutosaveSettings as ScopeAutosaveSettings
import qualified TD.Data.BusinessConnection as BusinessConnection
import qualified TD.Data.BusinessMessage as BusinessMessage
import qualified TD.Data.Location as Location
import qualified TD.Data.ChatType as ChatType
import qualified TD.Data.CallbackQueryPayload as CallbackQueryPayload
import qualified TD.Data.WidgetQueryType as WidgetQueryType
import qualified TD.Data.TonWalletCard as TonWalletCard
import qualified TD.Data.Address as Address
import qualified TD.Data.OrderInfo as OrderInfo
import qualified TD.Data.Poll as Poll
import qualified TD.Data.ChatInviteLink as ChatInviteLink
import qualified TD.Data.ChatMember as ChatMember
import qualified TD.Data.ChatJoinRequest as ChatJoinRequest
import qualified TD.Data.ChatBoost as ChatBoost
import qualified TD.Data.MessageReaction as MessageReaction

-- | Contains notifications about data changes
data Update
  = UpdateAuthorizationState -- ^ The user authorization state has changed
    { authorization_state :: Maybe AuthorizationState.AuthorizationState -- ^ New authorization state
    }
  | UpdateNewMessage -- ^ A new message was received; can also be an outgoing message
    { message :: Maybe Message.Message -- ^ The new message
    }
  | UpdateMessageSendAcknowledged -- ^ A request to send a message has reached the Telegram server. This doesn't mean that the message will be sent successfully. This update is sent only if the option "use_quick_ack" is set to true. This update may be sent multiple times for the same message
    { chat_id    :: Maybe Int -- ^ The chat identifier of the sent message
    , message_id :: Maybe Int -- ^ A temporary message identifier
    }
  | UpdateMessageSendSucceeded -- ^ A message has been successfully sent
    { message        :: Maybe Message.Message -- ^ The sent message. Almost any field of the new message can be different from the corresponding field of the original message. For example, the field scheduling_state may change, making the message scheduled or non-scheduled
    , old_message_id :: Maybe Int             -- ^ The previous temporary message identifier
    }
  | UpdateMessageSendFailed -- ^ A message failed to send. Be aware that some messages being sent can be irrecoverably deleted, in which case updateDeleteMessages will be received instead of this update
    { message        :: Maybe Message.Message -- ^ The message that failed to send
    , old_message_id :: Maybe Int             -- ^ The previous temporary message identifier
    , _error         :: Maybe Error.Error     -- ^ The cause of the message sending failure
    }
  | UpdateMessageContent -- ^ The message content has changed
    { chat_id     :: Maybe Int                           -- ^ Chat identifier
    , message_id  :: Maybe Int                           -- ^ Message identifier
    , new_content :: Maybe MessageContent.MessageContent -- ^ New message content
    }
  | UpdateMessageEphemeralContent -- ^ The message ephemeral content has changed
    { chat_id           :: Maybe Int                                             -- ^ Chat identifier
    , message_id        :: Maybe Int                                             -- ^ Message identifier
    , ephemeral_content :: Maybe EphemeralMessageContent.EphemeralMessageContent -- ^ New ephemeral content of the message; may be null if none
    }
  | UpdateMessageEdited -- ^ A message was edited. Changes in the message content will come in a separate updateMessageContent
    { chat_id      :: Maybe Int                     -- ^ Chat identifier
    , message_id   :: Maybe Int                     -- ^ Message identifier
    , edit_date    :: Maybe Int                     -- ^ Point in time (Unix timestamp) when the message was edited
    , reply_markup :: Maybe ReplyMarkup.ReplyMarkup -- ^ New message reply markup; may be null
    }
  | UpdateMessageIsPinned -- ^ The message pinned state was changed
    { chat_id    :: Maybe Int  -- ^ Chat identifier
    , message_id :: Maybe Int  -- ^ The message identifier
    , is_pinned  :: Maybe Bool -- ^ True, if the message is pinned
    }
  | UpdateMessageInteractionInfo -- ^ The information about interactions with a message has changed
    { chat_id          :: Maybe Int                                           -- ^ Chat identifier
    , message_id       :: Maybe Int                                           -- ^ Message identifier
    , interaction_info :: Maybe MessageInteractionInfo.MessageInteractionInfo -- ^ New information about interactions with the message; may be null
    }
  | UpdateMessageContentOpened -- ^ The message content was opened. Updates voice note messages to "listened", video note messages to "viewed", and starts the self-destruct timer
    { chat_id    :: Maybe Int -- ^ Chat identifier
    , message_id :: Maybe Int -- ^ Message identifier
    }
  | UpdateMessageMentionRead -- ^ A message with an unread mention was read
    { chat_id              :: Maybe Int -- ^ Chat identifier
    , message_id           :: Maybe Int -- ^ Message identifier
    , unread_mention_count :: Maybe Int -- ^ The new number of unread mention messages left in the chat
    }
  | UpdateMessageUnreadReactions -- ^ The list of unread reactions added to a message was changed
    { chat_id               :: Maybe Int                             -- ^ Chat identifier
    , message_id            :: Maybe Int                             -- ^ Message identifier
    , unread_reactions      :: Maybe [UnreadReaction.UnreadReaction] -- ^ The new list of unread reactions
    , unread_reaction_count :: Maybe Int                             -- ^ The new number of messages with unread reactions in the chat
    }
  | UpdateMessageContainsUnreadPollVotes -- ^ Unread votes were added to or removed from a poll message
    { chat_id                    :: Maybe Int  -- ^ Chat identifier
    , message_id                 :: Maybe Int  -- ^ Message identifier
    , contains_unread_poll_votes :: Maybe Bool -- ^ True, if the message is a poll message with unread votes
    , unread_poll_vote_count     :: Maybe Int  -- ^ The new number of messages with unread poll votes in the chat
    }
  | UpdateMessageFactCheck -- ^ A fact-check added to a message was changed
    { chat_id    :: Maybe Int                 -- ^ Chat identifier
    , message_id :: Maybe Int                 -- ^ Message identifier
    , fact_check :: Maybe FactCheck.FactCheck -- ^ The new fact-check; may be null if none
    }
  | UpdateMessageSuggestedPostInfo -- ^ Information about the suggested post of a message was changed
    { chat_id             :: Maybe Int                                 -- ^ Chat identifier
    , message_id          :: Maybe Int                                 -- ^ Message identifier
    , suggested_post_info :: Maybe SuggestedPostInfo.SuggestedPostInfo -- ^ The new information about the suggested post; may be null if the message is no longer a suggested post
    }
  | UpdateMessageLiveLocationViewed -- ^ A message with a live location was viewed. When the update is received, the application is expected to update the live location
    { chat_id    :: Maybe Int -- ^ Identifier of the chat with the live location message
    , message_id :: Maybe Int -- ^ Identifier of the message with the live location
    }
  | UpdateVideoPublished -- ^ An automatically scheduled message with a video has been successfully sent after conversion
    { chat_id    :: Maybe Int -- ^ Identifier of the chat with the message
    , message_id :: Maybe Int -- ^ Identifier of the sent message
    }
  | UpdateNewChat -- ^ A new chat has been loaded/created. This update is guaranteed to come before the chat identifier is returned to the application. The chat field changes will be reported through separate updates
    { chat :: Maybe Chat.Chat -- ^ The chat
    }
  | UpdateChatTitle -- ^ The title of a chat was changed
    { chat_id :: Maybe Int    -- ^ Chat identifier
    , title   :: Maybe T.Text -- ^ The new chat title
    }
  | UpdateChatPhoto -- ^ A chat photo was changed
    { chat_id :: Maybe Int                         -- ^ Chat identifier
    , photo   :: Maybe ChatPhotoInfo.ChatPhotoInfo -- ^ The new chat photo; may be null
    }
  | UpdateChatAccentColors -- ^ Chat accent colors have changed
    { chat_id                            :: Maybe Int                                   -- ^ Chat identifier
    , accent_color_id                    :: Maybe Int                                   -- ^ The new chat accent color identifier
    , background_custom_emoji_id         :: Maybe Int                                   -- ^ The new identifier of a custom emoji to be shown on the reply header and link preview background; 0 if none
    , upgraded_gift_colors               :: Maybe UpgradedGiftColors.UpgradedGiftColors -- ^ Color scheme based on an upgraded gift to be used for the chat instead of accent_color_id and background_custom_emoji_id; may be null if none
    , profile_accent_color_id            :: Maybe Int                                   -- ^ The new chat profile accent color identifier; -1 if none
    , profile_background_custom_emoji_id :: Maybe Int                                   -- ^ The new identifier of a custom emoji to be shown on the profile background; 0 if none
    }
  | UpdateChatPermissions -- ^ Chat permissions were changed
    { chat_id     :: Maybe Int                             -- ^ Chat identifier
    , permissions :: Maybe ChatPermissions.ChatPermissions -- ^ The new chat permissions
    }
  | UpdateChatLastMessage -- ^ The last message of a chat was changed
    { chat_id      :: Maybe Int                         -- ^ Chat identifier
    , last_message :: Maybe Message.Message             -- ^ The new last message in the chat; may be null if the last message became unknown. While the last message is unknown, new messages can be added to the chat without the corresponding updateNewMessage update
    , positions    :: Maybe [ChatPosition.ChatPosition] -- ^ The new chat positions in the chat lists
    }
  | UpdateChatPosition -- ^ The position of a chat in a chat list has changed. An updateChatLastMessage or updateChatDraftMessage update might be sent instead of the update
    { chat_id  :: Maybe Int                       -- ^ Chat identifier
    , position :: Maybe ChatPosition.ChatPosition -- ^ New chat position. If the new order is 0, then the chat needs to be removed from the list
    }
  | UpdateChatAddedToList -- ^ A chat was added to a chat list
    { chat_id   :: Maybe Int               -- ^ Chat identifier
    , chat_list :: Maybe ChatList.ChatList -- ^ The chat list to which the chat was added
    }
  | UpdateChatRemovedFromList -- ^ A chat was removed from a chat list
    { chat_id   :: Maybe Int               -- ^ Chat identifier
    , chat_list :: Maybe ChatList.ChatList -- ^ The chat list from which the chat was removed
    }
  | UpdateChatReadInbox -- ^ Incoming messages were read or the number of unread messages has been changed
    { chat_id                    :: Maybe Int -- ^ Chat identifier
    , last_read_inbox_message_id :: Maybe Int -- ^ Identifier of the last read incoming message
    , unread_count               :: Maybe Int -- ^ The number of unread messages left in the chat
    }
  | UpdateChatReadOutbox -- ^ Outgoing messages were read
    { chat_id                     :: Maybe Int -- ^ Chat identifier
    , last_read_outbox_message_id :: Maybe Int -- ^ Identifier of the last read outgoing message
    }
  | UpdateChatActionBar -- ^ The chat action bar was changed
    { chat_id    :: Maybe Int                         -- ^ Chat identifier
    , action_bar :: Maybe ChatActionBar.ChatActionBar -- ^ The new value of the action bar; may be null
    }
  | UpdateChatBusinessBotManageBar -- ^ The bar for managing a business bot was changed in a chat
    { chat_id                 :: Maybe Int                                       -- ^ Chat identifier
    , business_bot_manage_bar :: Maybe BusinessBotManageBar.BusinessBotManageBar -- ^ The new value of the business bot manage bar; may be null
    }
  | UpdateChatAvailableReactions -- ^ The chat available reactions were changed
    { chat_id             :: Maybe Int                                           -- ^ Chat identifier
    , available_reactions :: Maybe ChatAvailableReactions.ChatAvailableReactions -- ^ The new reactions available in the chat
    }
  | UpdateChatDraftMessage -- ^ A chat draft has changed. Be aware that the update may come in the currently opened chat but with old content of the draft. If the user has changed the content of the draft, this update mustn't be applied
    { chat_id       :: Maybe Int                         -- ^ Chat identifier
    , draft_message :: Maybe DraftMessage.DraftMessage   -- ^ The new draft message; may be null if none
    , positions     :: Maybe [ChatPosition.ChatPosition] -- ^ The new chat positions in the chat lists
    }
  | UpdateChatTextCompositionParameters -- ^ Default parameters for text composition with AI in a chat have changed
    { chat_id                     :: Maybe Int                                                 -- ^ Chat identifier
    , text_composition_parameters :: Maybe TextCompositionParameters.TextCompositionParameters -- ^ The new default parameters; may be null if none
    }
  | UpdateChatEmojiStatus -- ^ The emoji status of a chat has changed
    { chat_id      :: Maybe Int                     -- ^ Chat identifier
    , emoji_status :: Maybe EmojiStatus.EmojiStatus -- ^ The new chat emoji status; may be null
    }
  | UpdateChatMessageSender -- ^ The message sender that is selected to send messages in a chat has changed
    { chat_id           :: Maybe Int                         -- ^ Chat identifier
    , message_sender_id :: Maybe MessageSender.MessageSender -- ^ New value of message_sender_id; may be null if the user can't change the message sender
    }
  | UpdateChatMessageAutoDeleteTime -- ^ The message auto-delete or self-destruct timer setting for a chat was changed
    { chat_id                  :: Maybe Int -- ^ Chat identifier
    , message_auto_delete_time :: Maybe Int -- ^ New value of message_auto_delete_time
    }
  | UpdateChatNotificationSettings -- ^ Notification settings for a chat were changed
    { chat_id               :: Maybe Int                                               -- ^ Chat identifier
    , notification_settings :: Maybe ChatNotificationSettings.ChatNotificationSettings -- ^ The new notification settings
    }
  | UpdateChatPendingJoinRequests -- ^ The chat pending join requests were changed
    { chat_id               :: Maybe Int                                       -- ^ Chat identifier
    , pending_join_requests :: Maybe ChatJoinRequestsInfo.ChatJoinRequestsInfo -- ^ The new data about pending join requests; may be null
    }
  | UpdateChatReplyMarkup -- ^ The chat reply markup was changed
    { chat_id              :: Maybe Int             -- ^ Chat identifier
    , reply_markup_message :: Maybe Message.Message -- ^ The message from which the reply markup must be used; may be null if there is no default reply markup in the chat
    }
  | UpdateChatBackground -- ^ The chat background was changed
    { chat_id    :: Maybe Int                           -- ^ Chat identifier
    , background :: Maybe ChatBackground.ChatBackground -- ^ The new chat background; may be null if the background was reset to the default
    }
  | UpdateChatTheme -- ^ The chat theme was changed
    { chat_id :: Maybe Int                 -- ^ Chat identifier
    , theme   :: Maybe ChatTheme.ChatTheme -- ^ The new theme of the chat; may be null if the theme was reset to the default
    }
  | UpdateChatUnreadMentionCount -- ^ The chat unread_mention_count has changed
    { chat_id              :: Maybe Int -- ^ Chat identifier
    , unread_mention_count :: Maybe Int -- ^ The number of unread mention messages left in the chat
    }
  | UpdateChatUnreadReactionCount -- ^ The chat unread_reaction_count has changed
    { chat_id               :: Maybe Int -- ^ Chat identifier
    , unread_reaction_count :: Maybe Int -- ^ The number of messages with unread reactions left in the chat
    }
  | UpdateChatUnreadPollVoteCount -- ^ The chat unread_poll_vote_count has changed
    { chat_id                :: Maybe Int -- ^ Chat identifier
    , unread_poll_vote_count :: Maybe Int -- ^ The number of messages with unread poll votes left in the chat
    }
  | UpdateChatVideoChat -- ^ A chat's video chat state has changed
    { chat_id    :: Maybe Int                 -- ^ Chat identifier
    , video_chat :: Maybe VideoChat.VideoChat -- ^ New value of video_chat
    }
  | UpdateChatDefaultDisableNotification -- ^ The value of the default disable_notification parameter, used when a message is sent to the chat, was changed
    { chat_id                      :: Maybe Int  -- ^ Chat identifier
    , default_disable_notification :: Maybe Bool -- ^ The new default_disable_notification value
    }
  | UpdateChatHasProtectedContent -- ^ Chat content was allowed or restricted for saving
    { chat_id               :: Maybe Int  -- ^ Chat identifier
    , has_protected_content :: Maybe Bool -- ^ New value of has_protected_content
    }
  | UpdateChatIsTranslatable -- ^ Translation of chat messages was enabled or disabled
    { chat_id         :: Maybe Int  -- ^ Chat identifier
    , is_translatable :: Maybe Bool -- ^ New value of is_translatable
    }
  | UpdateChatIsMarkedAsUnread -- ^ A chat was marked as unread or was read
    { chat_id             :: Maybe Int  -- ^ Chat identifier
    , is_marked_as_unread :: Maybe Bool -- ^ New value of is_marked_as_unread
    }
  | UpdateChatIsMarkedAsSpam -- ^ A chat was automatically marked as spam or the mark was removed
    { chat_id           :: Maybe Int  -- ^ Chat identifier
    , is_marked_as_spam :: Maybe Bool -- ^ New value of is_marked_as_spam
    }
  | UpdateChatViewAsTopics -- ^ A chat's default appearance has changed
    { chat_id        :: Maybe Int  -- ^ Chat identifier
    , view_as_topics :: Maybe Bool -- ^ New value of view_as_topics
    }
  | UpdateChatBlockList -- ^ A chat was blocked or unblocked
    { chat_id    :: Maybe Int                 -- ^ Chat identifier
    , block_list :: Maybe BlockList.BlockList -- ^ Block list to which the chat is added; may be null if none
    }
  | UpdateChatHasScheduledMessages -- ^ A chat's has_scheduled_messages field has changed
    { chat_id                :: Maybe Int  -- ^ Chat identifier
    , has_scheduled_messages :: Maybe Bool -- ^ New value of has_scheduled_messages
    }
  | UpdateChatHasWelcomeMessages -- ^ A chat's has_welcome_messages field has changed
    { chat_id              :: Maybe Int  -- ^ Chat identifier
    , has_welcome_messages :: Maybe Bool -- ^ New value of has_welcome_messages
    }
  | UpdateChatFolders -- ^ The list of chat folders or a chat folder has changed
    { chat_folders            :: Maybe [ChatFolderInfo.ChatFolderInfo] -- ^ The new list of chat folders
    , main_chat_list_position :: Maybe Int                             -- ^ Position of the main chat list among chat folders; 0-based
    , are_tags_enabled        :: Maybe Bool                            -- ^ True, if folder tags are enabled
    }
  | UpdateNewsfeedReadPosition -- ^ The position of the last read message in the newsfeed has changed
    { chat_folder_id :: Maybe Int                               -- ^ Identifier of the chat folder to which the newsfeed belongs; 0 for the newsfeed of all joined channels
    , read_position  :: Maybe NewsfeedPosition.NewsfeedPosition -- ^ The new position of the last read message
    }
  | UpdateChatOnlineMemberCount -- ^ The number of online group members has changed. This update with a non-zero number of online group members is sent only for currently opened chats. There is no guarantee that it is sent just after the number of online users has changed
    { chat_id             :: Maybe Int -- ^ Identifier of the chat
    , online_member_count :: Maybe Int -- ^ New number of online members in the chat, or 0 if unknown
    }
  | UpdateSavedMessagesTopic -- ^ Basic information about a Saved Messages topic has changed. This update is guaranteed to come before the topic identifier is returned to the application
    { topic :: Maybe SavedMessagesTopic.SavedMessagesTopic -- ^ New data about the topic
    }
  | UpdateSavedMessagesTopicCount -- ^ The number of Saved Messages topics has changed
    { topic_count :: Maybe Int -- ^ Approximate total number of Saved Messages topics
    }
  | UpdateDirectMessagesChatTopic -- ^ Basic information about a topic in a channel direct messages chat administered by the current user has changed. This update is guaranteed to come before the topic identifier is returned to the application
    { _topic :: Maybe DirectMessagesChatTopic.DirectMessagesChatTopic -- ^ New data about the topic
    }
  | UpdateTopicMessageCount -- ^ The number of messages in a topic has changed; for Saved Messages and channel direct messages chat topics only
    { chat_id       :: Maybe Int                       -- ^ Identifier of the chat in a topic of which the number of messages has changed
    , topic_id      :: Maybe MessageTopic.MessageTopic -- ^ Identifier of the topic
    , message_count :: Maybe Int                       -- ^ Approximate number of messages in the topic
    }
  | UpdateQuickReplyShortcut -- ^ Basic information about a quick reply shortcut has changed. This update is guaranteed to come before the quick shortcut name is returned to the application
    { shortcut :: Maybe QuickReplyShortcut.QuickReplyShortcut -- ^ New data about the shortcut
    }
  | UpdateQuickReplyShortcutDeleted -- ^ A quick reply shortcut and all its messages were deleted
    { shortcut_id :: Maybe Int -- ^ The identifier of the deleted shortcut
    }
  | UpdateQuickReplyShortcuts -- ^ The list of quick reply shortcuts has changed
    { shortcut_ids :: Maybe [Int] -- ^ The new list of identifiers of quick reply shortcuts
    }
  | UpdateQuickReplyShortcutMessages -- ^ The list of quick reply shortcut messages has changed
    { shortcut_id :: Maybe Int                                   -- ^ The identifier of the shortcut
    , messages    :: Maybe [QuickReplyMessage.QuickReplyMessage] -- ^ The new list of quick reply messages for the shortcut in order from the first to the last sent
    }
  | UpdateChatWelcomeMessages -- ^ The list of welcome messages of a chat has changed
    { chat_id   :: Maybe Int                             -- ^ The identifier of the chat
    , _messages :: Maybe [WelcomeMessage.WelcomeMessage] -- ^ The new list of welcome messages of the chat in the order from the first to the last sent
    }
  | UpdateForumTopicInfo -- ^ Basic information about a topic in a forum chat was changed
    { info :: Maybe ForumTopicInfo.ForumTopicInfo -- ^ New information about the topic
    }
  | UpdateForumTopic -- ^ Information about a topic in a forum chat was changed
    { chat_id                     :: Maybe Int                                               -- ^ Chat identifier
    , forum_topic_id              :: Maybe Int                                               -- ^ Forum topic identifier of the topic
    , is_pinned                   :: Maybe Bool                                              -- ^ True, if the topic is pinned in the topic list
    , last_read_inbox_message_id  :: Maybe Int                                               -- ^ Identifier of the last read incoming message
    , last_read_outbox_message_id :: Maybe Int                                               -- ^ Identifier of the last read outgoing message
    , unread_mention_count        :: Maybe Int                                               -- ^ Number of unread messages with a mention/reply in the topic
    , unread_reaction_count       :: Maybe Int                                               -- ^ Number of messages with unread reactions in the topic
    , unread_poll_vote_count      :: Maybe Int                                               -- ^ Number of messages with unread poll votes in the topic
    , notification_settings       :: Maybe ChatNotificationSettings.ChatNotificationSettings -- ^ Notification settings for the topic
    , draft_message               :: Maybe DraftMessage.DraftMessage                         -- ^ A draft of a message in the topic; may be null if none
    }
  | UpdateScopeNotificationSettings -- ^ Notification settings for some type of chats were updated
    { scope                  :: Maybe NotificationSettingsScope.NotificationSettingsScope -- ^ Types of chats for which notification settings were updated
    , _notification_settings :: Maybe ScopeNotificationSettings.ScopeNotificationSettings -- ^ The new notification settings
    }
  | UpdateReactionNotificationSettings -- ^ Notification settings for reactions were updated
    { __notification_settings :: Maybe ReactionNotificationSettings.ReactionNotificationSettings -- ^ The new notification settings
    }
  | UpdateNotification -- ^ A notification was changed
    { notification_group_id :: Maybe Int                       -- ^ Unique notification group identifier
    , notification          :: Maybe Notification.Notification -- ^ Changed notification
    }
  | UpdateNotificationGroup -- ^ A list of active notifications in a notification group has changed
    { notification_group_id         :: Maybe Int                                         -- ^ Unique notification group identifier
    , _type                         :: Maybe NotificationGroupType.NotificationGroupType -- ^ New type of the notification group
    , chat_id                       :: Maybe Int                                         -- ^ Identifier of a chat to which all notifications in the group belong
    , notification_settings_chat_id :: Maybe Int                                         -- ^ Identifier of the chat whose notification settings must be applied to the added notifications
    , notification_sound_id         :: Maybe Int                                         -- ^ Identifier of the notification sound to be played; 0 if sound is disabled
    , total_count                   :: Maybe Int                                         -- ^ Total number of unread notifications in the group; can be greater than the number of active notifications
    , added_notifications           :: Maybe [Notification.Notification]                 -- ^ List of added group notifications, sorted by notification identifier
    , removed_notification_ids      :: Maybe [Int]                                       -- ^ Identifiers of removed group notifications, sorted by notification identifier
    }
  | UpdateActiveNotifications -- ^ Contains active notifications that were shown on previous application launches. This update is sent only if the message database is used. In that case, it comes once before any updateNotification and updateNotificationGroup updates
    { groups :: Maybe [NotificationGroup.NotificationGroup] -- ^ Lists of active notification groups
    }
  | UpdateHavePendingNotifications -- ^ Describes whether there are some pending notification updates. Can be used to prevent the application from being killed while there are some pending notifications
    { have_delayed_notifications    :: Maybe Bool -- ^ True, if there are some delayed notification updates, which will be sent soon
    , have_unreceived_notifications :: Maybe Bool -- ^ True, if there can be some yet unreceived notifications, which are being fetched from the server
    }
  | UpdateDeleteMessages -- ^ Some messages were deleted
    { chat_id      :: Maybe Int   -- ^ Chat identifier
    , message_ids  :: Maybe [Int] -- ^ Identifiers of the deleted messages
    , is_permanent :: Maybe Bool  -- ^ True, if the messages are permanently deleted by a user (as opposed to just becoming inaccessible)
    , from_cache   :: Maybe Bool  -- ^ True, if the messages are deleted only from the cache and can possibly be retrieved again in the future
    }
  | UpdateChatAction -- ^ A message sender's activity in the chat has changed
    { chat_id   :: Maybe Int                         -- ^ Chat identifier
    , topic_id  :: Maybe MessageTopic.MessageTopic   -- ^ Identifier of the specific topic in which the action was performed; may be null if none
    , sender_id :: Maybe MessageSender.MessageSender -- ^ Identifier of a message sender performing the action
    , action    :: Maybe ChatAction.ChatAction       -- ^ The action
    }
  | UpdatePendingMessage -- ^ A new pending text or rich message was received in a chat with a bot. The message must be shown in the chat for at most getOption("pending_text_message_period") seconds, replace any other pending message with the same draft_id with animation, and be deleted whenever any incoming message or a pending message with another draft_id is received in the message thread
    { chat_id        :: Maybe Int                           -- ^ Chat identifier
    , forum_topic_id :: Maybe Int                           -- ^ The identifier of the forum topic in which the message will be sent; 0 if none
    , draft_id       :: Maybe Int                           -- ^ Unique identifier of the message draft within the message thread
    , can_stop       :: Maybe Bool                          -- ^ True, if a button that calls stopPendingMessage to stop further message generation must be shown
    , keep_on_stop   :: Maybe Bool                          -- ^ True, if the pending message must not be automatically deleted when the user presses the Stop button
    , content        :: Maybe MessageContent.MessageContent -- ^ Content of the message; always of the type messageText or messageRichMessage
    }
  | UpdateStopMessageDraft -- ^ A message draft generation was stopped by the user
    { chat_id        :: Maybe Int -- ^ Chat identifier
    , forum_topic_id :: Maybe Int -- ^ The forum topic identifier of the message draft
    , draft_id       :: Maybe Int -- ^ Identifier of the message draft within the message thread
    }
  | UpdateCommunity -- ^ Some data of a community has changed. This update is guaranteed to come before the community identifier is returned to the application
    { community :: Maybe Community.Community -- ^ New data about the community
    }
  | UpdateUserStatus -- ^ The user went online or offline
    { user_id :: Maybe Int                   -- ^ User identifier
    , status  :: Maybe UserStatus.UserStatus -- ^ New status of the user
    }
  | UpdateUser -- ^ Some data of a user has changed. This update is guaranteed to come before the user identifier is returned to the application
    { user :: Maybe User.User -- ^ New data about the user
    }
  | UpdateBasicGroup -- ^ Some data of a basic group has changed. This update is guaranteed to come before the basic group identifier is returned to the application
    { basic_group :: Maybe BasicGroup.BasicGroup -- ^ New data about the group
    }
  | UpdateSupergroup -- ^ Some data of a supergroup or a channel has changed. This update is guaranteed to come before the supergroup identifier is returned to the application
    { supergroup :: Maybe Supergroup.Supergroup -- ^ New data about the supergroup
    }
  | UpdateSecretChat -- ^ Some data of a secret chat has changed. This update is guaranteed to come before the secret chat identifier is returned to the application
    { secret_chat :: Maybe SecretChat.SecretChat -- ^ New data about the secret chat
    }
  | UpdateUserFullInfo -- ^ Some data in userFullInfo has been changed
    { user_id        :: Maybe Int                       -- ^ User identifier
    , user_full_info :: Maybe UserFullInfo.UserFullInfo -- ^ New full information about the user
    }
  | UpdateBasicGroupFullInfo -- ^ Some data in basicGroupFullInfo has been changed
    { basic_group_id        :: Maybe Int                                   -- ^ Identifier of a basic group
    , basic_group_full_info :: Maybe BasicGroupFullInfo.BasicGroupFullInfo -- ^ New full information about the group
    }
  | UpdateSupergroupFullInfo -- ^ Some data in supergroupFullInfo has been changed
    { supergroup_id        :: Maybe Int                                   -- ^ Identifier of the supergroup or channel
    , supergroup_full_info :: Maybe SupergroupFullInfo.SupergroupFullInfo -- ^ New full information about the supergroup
    }
  | UpdateCommunityFullInfo -- ^ Some data in communityFullInfo has been changed
    { community_id        :: Maybe Int                                 -- ^ Identifier of the community
    , community_full_info :: Maybe CommunityFullInfo.CommunityFullInfo -- ^ New full information about the community
    }
  | UpdateServiceNotification -- ^ A service notification from the server was received. Upon receiving this, the application must show a popup with the content of the notification
    { __type  :: Maybe T.Text                        -- ^ Notification type. If the type begins with "AUTH_KEY_DROP_", then two buttons "Cancel" and "Log out" must be shown under the notification; if the user presses the second, all local data must be destroyed using the Destroy method
    , content :: Maybe MessageContent.MessageContent -- ^ Notification content
    }
  | UpdateNewOauthRequest -- ^ An OAuth authorization request was received
    { domain   :: Maybe T.Text -- ^ A domain of the URL where the user authorizes
    , location :: Maybe T.Text -- ^ Human-readable description of a country and a region from which the authorization is performed, based on the IP address
    , url      :: Maybe T.Text -- ^ The URL to pass to getOauthLinkInfo; the link is valid for 60 seconds
    }
  | UpdateFile -- ^ Information about a file was updated
    { file :: Maybe File.File -- ^ New data about the file
    }
  | UpdateFileGenerationStart -- ^ The file generation process needs to be started by the application. Use setFileGenerationProgress and finishFileGeneration to generate the file
    { generation_id    :: Maybe Int    -- ^ Unique identifier for the generation process
    , original_path    :: Maybe T.Text -- ^ The original path specified by the application in inputFileGenerated
    , destination_path :: Maybe T.Text -- ^ The path to a file that must be created and where the new file must be generated by the application. If the application has no access to the path, it can use writeGeneratedFilePart to generate the file
    , conversion       :: Maybe T.Text -- ^ If the conversion is "#url#", then original_path contains an HTTP/HTTPS URL of a file that must be downloaded by the application. Otherwise, this is the conversion specified by the application in inputFileGenerated
    }
  | UpdateFileGenerationStop -- ^ File generation is no longer needed
    { generation_id :: Maybe Int -- ^ Unique identifier for the generation process
    }
  | UpdateFileDownloads -- ^ The state of the file download list has changed
    { total_size      :: Maybe Int -- ^ Total size of files in the file download list, in bytes
    , total_count     :: Maybe Int -- ^ Total number of files in the file download list
    , downloaded_size :: Maybe Int -- ^ Total downloaded size of files in the file download list, in bytes
    }
  | UpdateFileAddedToDownloads -- ^ A file was added to the file download list. This update is sent only after the file download list is loaded for the first time
    { file_download :: Maybe FileDownload.FileDownload                 -- ^ The added file download
    , counts        :: Maybe DownloadedFileCounts.DownloadedFileCounts -- ^ New number of files being downloaded and recently downloaded files found
    }
  | UpdateFileDownload -- ^ A file download was changed. This update is sent only after the file download list is loaded for the first time
    { file_id       :: Maybe Int                                       -- ^ File identifier
    , complete_date :: Maybe Int                                       -- ^ Point in time (Unix timestamp) when the file downloading was completed; 0 if the file downloading isn't completed
    , is_paused     :: Maybe Bool                                      -- ^ True, if downloading of the file is paused
    , counts        :: Maybe DownloadedFileCounts.DownloadedFileCounts -- ^ New number of files being downloaded and recently downloaded files found
    }
  | UpdateFileRemovedFromDownloads -- ^ A file was removed from the file download list. This update is sent only after the file download list is loaded for the first time
    { file_id :: Maybe Int                                       -- ^ File identifier
    , counts  :: Maybe DownloadedFileCounts.DownloadedFileCounts -- ^ New number of files being downloaded and recently downloaded files found
    }
  | UpdateApplicationVerificationRequired -- ^ A request can't be completed unless application verification is performed; for official mobile applications only. The method setApplicationVerificationToken must be called once the verification is completed or failed
    { verification_id      :: Maybe Int    -- ^ Unique identifier for the verification process
    , nonce                :: Maybe T.Text -- ^ Unique base64url-encoded nonce for the classic Play Integrity verification (https://developer.android.com/google/play/integrity/classic) for Android, or a unique string to compare with the verify_nonce field from a push notification for iOS
    , cloud_project_number :: Maybe Int    -- ^ Cloud project number to pass to the Play Integrity API on Android
    }
  | UpdateApplicationRecaptchaVerificationRequired -- ^ A request can't be completed unless reCAPTCHA verification is performed; for official mobile applications only. The method setApplicationVerificationToken must be called once the verification is completed or failed
    { verification_id  :: Maybe Int    -- ^ Unique identifier for the verification process
    , _action          :: Maybe T.Text -- ^ The action for the check
    , recaptcha_key_id :: Maybe T.Text -- ^ Identifier of the reCAPTCHA key
    }
  | UpdateCall -- ^ A new call was created or information about a call was updated
    { call :: Maybe Call.Call -- ^ New data about a call
    }
  | UpdateGroupCall -- ^ Information about a group call was updated
    { group_call :: Maybe GroupCall.GroupCall -- ^ New data about the group call
    }
  | UpdateGroupCallParticipant -- ^ Information about a group call participant was changed. The updates are sent only after the group call is received through getGroupCall and only if the call is joined or being joined
    { group_call_id :: Maybe Int                                       -- ^ Identifier of the group call
    , participant   :: Maybe GroupCallParticipant.GroupCallParticipant -- ^ New data about the participant
    }
  | UpdateGroupCallParticipants -- ^ The list of group call participants who can send and receive encrypted call data has changed; for group calls not bound to a chat only
    { group_call_id        :: Maybe Int   -- ^ Identifier of the group call
    , participant_user_ids :: Maybe [Int] -- ^ New list of group call participant user identifiers. The identifiers may be invalid or the corresponding users may be unknown. The participants must be shown in the list of group call participants even if there is no information about them
    }
  | UpdateGroupCallVerificationState -- ^ The verification state of an encrypted group call has changed; for group calls not bound to a chat only
    { group_call_id :: Maybe Int      -- ^ Identifier of the group call
    , generation    :: Maybe Int      -- ^ The call state generation to which the emoji corresponds. If the generation is different for two users, then their emoji may also be different
    , emojis        :: Maybe [T.Text] -- ^ Group call state fingerprint represented as 4 emoji; may be empty if the state isn't verified yet
    }
  | UpdateNewGroupCallMessage -- ^ A new message was received in a group call
    { group_call_id :: Maybe Int                               -- ^ Identifier of the group call
    , _message      :: Maybe GroupCallMessage.GroupCallMessage -- ^ The message
    }
  | UpdateNewGroupCallPaidReaction -- ^ A new paid reaction was received in a live story group call
    { group_call_id :: Maybe Int                         -- ^ Identifier of the group call
    , sender_id     :: Maybe MessageSender.MessageSender -- ^ Identifier of the sender of the reaction
    , star_count    :: Maybe Int                         -- ^ The number of Telegram Stars that were paid to send the reaction
    }
  | UpdateGroupCallMessageSendFailed -- ^ A group call message failed to send
    { group_call_id :: Maybe Int         -- ^ Identifier of the group call
    , _message_id   :: Maybe Int         -- ^ Message identifier
    , _error        :: Maybe Error.Error -- ^ The cause of the message sending failure
    }
  | UpdateGroupCallMessagesDeleted -- ^ Some group call messages were deleted
    { group_call_id :: Maybe Int   -- ^ Identifier of the group call
    , _message_ids  :: Maybe [Int] -- ^ Identifiers of the deleted messages
    }
  | UpdateLiveStoryTopDonors -- ^ The list of top donors in the live story group call has changed
    { group_call_id :: Maybe Int                             -- ^ Identifier of the group call
    , donors        :: Maybe LiveStoryDonors.LiveStoryDonors -- ^ New list of live story donors
    }
  | UpdateNewCallSignalingData -- ^ New call signaling data arrived
    { call_id :: Maybe Int           -- ^ The call identifier
    , _data   :: Maybe BS.ByteString -- ^ The data
    }
  | UpdateGiftAuctionState -- ^ The state of a gift auction was updated
    { state :: Maybe GiftAuctionState.GiftAuctionState -- ^ New state of the auction
    }
  | UpdateActiveGiftAuctions -- ^ The list of auctions in which the current user participates has changed
    { states :: Maybe [GiftAuctionState.GiftAuctionState] -- ^ New states of the auctions
    }
  | UpdateUserPrivacySettingRules -- ^ Some privacy setting rules have been changed
    { setting :: Maybe UserPrivacySetting.UserPrivacySetting           -- ^ The privacy setting
    , rules   :: Maybe UserPrivacySettingRules.UserPrivacySettingRules -- ^ New privacy rules
    }
  | UpdateUnreadMessageCount -- ^ The number of unread messages in a chat list has changed. This update is sent only if the message database is used
    { chat_list            :: Maybe ChatList.ChatList -- ^ The chat list with a changed number of unread messages
    , unread_count         :: Maybe Int               -- ^ Total number of unread messages
    , unread_unmuted_count :: Maybe Int               -- ^ Total number of unread messages in unmuted chats
    }
  | UpdateUnreadChatCount -- ^ The number of unread chats, i.e., with unread messages or marked as unread, has changed. This update is sent only if the message database is used
    { chat_list                      :: Maybe ChatList.ChatList -- ^ The chat list with a changed number of unread messages
    , total_count                    :: Maybe Int               -- ^ Approximate total number of chats in the chat list
    , unread_count                   :: Maybe Int               -- ^ Total number of unread chats
    , unread_unmuted_count           :: Maybe Int               -- ^ Total number of unread unmuted chats
    , marked_as_unread_count         :: Maybe Int               -- ^ Total number of chats marked as unread
    , marked_as_unread_unmuted_count :: Maybe Int               -- ^ Total number of unmuted chats marked as unread
    }
  | UpdateChatJoinResult -- ^ A join request from the user was completed
    { query_id :: Maybe Int                                         -- ^ Identifier of the join request query as received in chatJoinResultGuardBotApprovalRequired. If the corresponding Web App is still open, then it must be closed
    , chat_id  :: Maybe Int                                         -- ^ Identifier of the joined chat, or 0 if the request wasn't approved
    , result   :: Maybe ChatJoinRequestResult.ChatJoinRequestResult -- ^ Result of the join
    }
  | UpdateStory -- ^ A story was changed
    { story :: Maybe Story.Story -- ^ The new information about the story
    }
  | UpdateStoryDeleted -- ^ A story became inaccessible
    { story_poster_chat_id :: Maybe Int -- ^ Identifier of the chat that posted the story
    , story_id             :: Maybe Int -- ^ Story identifier
    }
  | UpdateStoryPostSucceeded -- ^ A story has been successfully posted
    { story        :: Maybe Story.Story -- ^ The posted story
    , old_story_id :: Maybe Int         -- ^ The previous temporary story identifier
    }
  | UpdateStoryPostFailed -- ^ A story failed to post. If the story posting is canceled, then updateStoryDeleted will be received instead of this update
    { story      :: Maybe Story.Story                           -- ^ The story that failed to post
    , _error     :: Maybe Error.Error                           -- ^ The cause of the story posting failure
    , error_type :: Maybe CanPostStoryResult.CanPostStoryResult -- ^ Type of the error; may be null if unknown
    }
  | UpdateChatActiveStories -- ^ The list of active stories posted by a specific chat has changed
    { active_stories :: Maybe ChatActiveStories.ChatActiveStories -- ^ The new list of active stories
    }
  | UpdateStoryListChatCount -- ^ The number of chats in a story list has changed
    { story_list :: Maybe StoryList.StoryList -- ^ The story list
    , chat_count :: Maybe Int                 -- ^ Approximate total number of chats with active stories in the list
    }
  | UpdateStoryStealthMode -- ^ Story stealth mode settings have changed
    { active_until_date   :: Maybe Int -- ^ Point in time (Unix timestamp) until which stealth mode is active; 0 if it is disabled
    , cooldown_until_date :: Maybe Int -- ^ Point in time (Unix timestamp) when stealth mode can be enabled again; 0 if there is no active cooldown
    }
  | UpdateAllowedBotUsernamePremiumSuffixes -- ^ Lists of suffixes allowed in secondary bot usernames, which can be added in addition to the main username if the bot's owner has a Telegram Premium subscription
    { suffixes :: Maybe [T.Text] -- ^ The list of allowed suffixes
    }
  | UpdateTrustedMiniAppBots -- ^ Lists of bots whose Mini Apps must be allowed to read text from the clipboard and must be opened without a warning
    { bot_user_ids :: Maybe [Int] -- ^ List of user identifiers of the bots; the corresponding users may not be sent using updateUser updates and may not be accessible
    }
  | UpdateOption -- ^ An option changed its value
    { name  :: Maybe T.Text                  -- ^ The option name
    , value :: Maybe OptionValue.OptionValue -- ^ The new option value
    }
  | UpdateStickerSet -- ^ A sticker set has changed
    { sticker_set :: Maybe StickerSet.StickerSet -- ^ The sticker set
    }
  | UpdateInstalledStickerSets -- ^ The list of installed sticker sets was updated
    { sticker_type    :: Maybe StickerType.StickerType -- ^ Type of the affected stickers
    , sticker_set_ids :: Maybe [Int]                   -- ^ The new list of installed ordinary sticker sets
    }
  | UpdateTrendingStickerSets -- ^ The list of trending sticker sets was updated or some of them were viewed
    { sticker_type :: Maybe StickerType.StickerType                 -- ^ Type of the affected stickers
    , sticker_sets :: Maybe TrendingStickerSets.TrendingStickerSets -- ^ The prefix of the list of trending sticker sets with the newest trending sticker sets
    }
  | UpdateRecentStickers -- ^ The list of recently used stickers was updated
    { is_attached :: Maybe Bool  -- ^ True, if the list of stickers attached to photo or video files was updated; otherwise, the list of sent stickers is updated
    , sticker_ids :: Maybe [Int] -- ^ The new list of file identifiers of recently used stickers
    }
  | UpdateFavoriteStickers -- ^ The list of favorite stickers was updated
    { sticker_ids :: Maybe [Int] -- ^ The new list of file identifiers of favorite stickers
    }
  | UpdateSavedAnimations -- ^ The list of saved animations was updated
    { animation_ids :: Maybe [Int] -- ^ The new list of file identifiers of saved animations
    }
  | UpdateSavedNotificationSounds -- ^ The list of saved notification sounds was updated. This update may not be sent until information about a notification sound was requested for the first time
    { notification_sound_ids :: Maybe [Int] -- ^ The new list of identifiers of saved notification sounds
    }
  | UpdateDefaultBackground -- ^ The default background has changed
    { for_dark_theme :: Maybe Bool                  -- ^ True, if the default background for a dark theme has changed
    , _background    :: Maybe Background.Background -- ^ The new default background; may be null
    }
  | UpdateEmojiChatThemes -- ^ The list of available emoji chat themes has changed
    { chat_themes :: Maybe [EmojiChatTheme.EmojiChatTheme] -- ^ The new list of emoji chat themes
    }
  | UpdateAccentColors -- ^ The list of supported accent colors has changed
    { colors                     :: Maybe [AccentColor.AccentColor] -- ^ Information about supported colors; colors with identifiers 0 (red), 1 (orange), 2 (purple/violet), 3 (green), 4 (cyan), 5 (blue), 6 (pink) must always be supported and aren't included in the list. The exact colors for the accent colors with identifiers 0-6 must be taken from the application theme
    , available_accent_color_ids :: Maybe [Int]                     -- ^ The list of accent color identifiers, which can be set through setAccentColor and setChatAccentColor. The colors must be shown in the specified order
    }
  | UpdateProfileAccentColors -- ^ The list of supported accent colors for user profiles has changed
    { _colors                    :: Maybe [ProfileAccentColor.ProfileAccentColor] -- ^ Information about supported colors
    , available_accent_color_ids :: Maybe [Int]                                   -- ^ The list of accent color identifiers, which can be set through setProfileAccentColor and setChatProfileAccentColor. The colors must be shown in the specified order
    }
  | UpdateWebBrowserSettings -- ^ Web browser settings have been updated
    { settings :: Maybe WebBrowserSettings.WebBrowserSettings -- ^ New settings
    }
  | UpdateLanguagePackStrings -- ^ Some language pack strings have been updated
    { localization_target :: Maybe T.Text                                  -- ^ Localization target to which the language pack belongs
    , language_pack_id    :: Maybe T.Text                                  -- ^ Identifier of the updated language pack
    , strings             :: Maybe [LanguagePackString.LanguagePackString] -- ^ List of changed language pack strings; empty if all strings have changed
    }
  | UpdateConnectionState -- ^ The connection state has changed. This update must be used only to show a human-readable description of the connection state
    { _state :: Maybe ConnectionState.ConnectionState -- ^ The new connection state
    }
  | UpdateWebProxyCarrierOpened -- ^ A web proxy carrier must be opened as described in webProxyCarrier. Messages passed by the page to the bridge object must be passed to processWebProxyCarrierMessage. Failures of the carrier must be reported with reportWebProxyCarrierError
    { carrier :: Maybe WebProxyCarrier.WebProxyCarrier -- ^ The carrier
    }
  | UpdateWebProxyCarrierData -- ^ Data must be delivered as an ArrayBuffer to the page of a web proxy carrier through the onmessage function of the bridge object, in the order of the updates
    { carrier_id :: Maybe Int           -- ^ Identifier of the carrier
    , _data      :: Maybe BS.ByteString -- ^ The data to deliver
    }
  | UpdateWebProxyCarrierClosed -- ^ A web proxy carrier must be closed. If the page has passed any message to the bridge object, then the application must deliver the string {"t":"close"} to the page, so that it can end its relay session, and destroy the web view shortly after, for example, in 200 milliseconds; otherwise, the web view must be destroyed immediately. Messages from the carrier received after this update must be ignored
    { carrier_id :: Maybe Int -- ^ Identifier of the carrier
    }
  | UpdateFreezeState -- ^ The freeze state of the current user's account has changed
    { is_frozen     :: Maybe Bool   -- ^ True, if the account is frozen
    , freezing_date :: Maybe Int    -- ^ Point in time (Unix timestamp) when the account was frozen; 0 if the account isn't frozen
    , deletion_date :: Maybe Int    -- ^ Point in time (Unix timestamp) when the account will be deleted and can't be unfrozen; 0 if the account isn't frozen
    , appeal_link   :: Maybe T.Text -- ^ The link to open to send an appeal to unfreeze the account
    }
  | UpdateAgeVerificationParameters -- ^ The parameters for age verification of the current user's account have changed
    { parameters :: Maybe AgeVerificationParameters.AgeVerificationParameters -- ^ Parameters for the age verification; may be null if age verification isn't needed
    }
  | UpdateTermsOfService -- ^ New terms of service must be accepted by the user. If the terms of service are declined, then the deleteAccount method must be called with the reason "Decline ToS update"
    { terms_of_service_id :: Maybe T.Text                        -- ^ Identifier of the terms of service
    , terms_of_service    :: Maybe TermsOfService.TermsOfService -- ^ The new terms of service
    }
  | UpdateUnconfirmedSession -- ^ The first unconfirmed session has changed
    { session                   :: Maybe UnconfirmedSession.UnconfirmedSession -- ^ The unconfirmed session; may be null if none
    , unconfirmed_session_count :: Maybe Int                                   -- ^ The total number of unconfirmed sessions
    }
  | UpdateAttachmentMenuBots -- ^ The list of bots added to the attachment or side menu has changed
    { bots :: Maybe [AttachmentMenuBot.AttachmentMenuBot] -- ^ The new list of bots. The bots must not be shown on the scheduled messages screen
    }
  | UpdateWebAppMessageSent -- ^ A message was sent by an opened Web App, so the Web App needs to be closed
    { web_app_launch_id :: Maybe Int -- ^ Identifier of the Web App launch
    }
  | UpdateActiveEmojiReactions -- ^ The list of active emoji reactions has changed
    { emojis :: Maybe [T.Text] -- ^ The new list of active emoji reactions
    }
  | UpdateAvailableMessageEffects -- ^ The list of available message effects has changed
    { reaction_effect_ids :: Maybe [Int] -- ^ The new list of available message effects from emoji reactions
    , sticker_effect_ids  :: Maybe [Int] -- ^ The new list of available message effects from Premium stickers
    }
  | UpdateDefaultReactionType -- ^ The type of default reaction has changed
    { reaction_type :: Maybe ReactionType.ReactionType -- ^ The new type of the default reaction
    }
  | UpdateDefaultPaidReactionType -- ^ The type of default paid reaction has changed
    { ___type :: Maybe PaidReactionType.PaidReactionType -- ^ The new type of the default paid reaction
    }
  | UpdateSavedMessagesTags -- ^ Tags used in Saved Messages or a Saved Messages topic have changed
    { saved_messages_topic_id :: Maybe Int                                 -- ^ Identifier of the Saved Messages topic whose tags were changed; 0 if tags for the whole chat have changed
    , tags                    :: Maybe SavedMessagesTags.SavedMessagesTags -- ^ The new tags
    }
  | UpdateActiveLiveLocationMessages -- ^ The list of messages with an active live location that need to be updated by the application has changed. The list is persistent across application restarts only if the message database is used
    { __messages :: Maybe [Message.Message] -- ^ The list of messages with active live locations
    }
  | UpdateOwnedStarCount -- ^ The number of Telegram Stars owned by the current user has changed
    { star_amount :: Maybe StarAmount.StarAmount -- ^ The new amount of owned Telegram Stars
    }
  | UpdateOwnedGramCount -- ^ The number of TON Grams owned by the current user has changed
    { gram_amount :: Maybe Int -- ^ The new owned amount, in the smallest units of TON Grams
    }
  | UpdateTonWalletState -- ^ The state of the TON wallet of the current user has changed
    { __state :: Maybe TonWalletState.TonWalletState -- ^ The new state of the wallet
    }
  | UpdateTonWalletGaslessTransfersInfo -- ^ The information about gasless transfers has changed
    { _info :: Maybe TonWalletGaslessTransfersInfo.TonWalletGaslessTransfersInfo -- ^ The new information about gasless transfers
    }
  | UpdateTonWalletTonConnectSession -- ^ A TON Connect session has changed
    { _session :: Maybe TonConnectSession.TonConnectSession -- ^ The new state of the session
    }
  | UpdateTonWalletTonConnectSessionDisconnectRequired -- ^ TON Connect sessions must be disconnected in a regular way
    { session_ids :: Maybe [Int] -- ^ Identifiers of the sessions
    }
  | UpdateChatRevenueAmount -- ^ The revenue earned from sponsored messages in a chat has changed. If the chat revenue screen is opened, then getChatRevenueTransactions may be called to fetch new transactions
    { chat_id        :: Maybe Int                                 -- ^ Identifier of the chat
    , revenue_amount :: Maybe ChatRevenueAmount.ChatRevenueAmount -- ^ New amount of earned revenue
    }
  | UpdateStarRevenueStatus -- ^ The Telegram Star revenue earned by a user or a chat has changed. If the Telegram Star transaction screen of the chat is opened, then getStarTransactions may be called to fetch new transactions
    { owner_id :: Maybe MessageSender.MessageSender         -- ^ Identifier of the owner of the Telegram Stars
    , _status  :: Maybe StarRevenueStatus.StarRevenueStatus -- ^ New Telegram Star revenue status
    }
  | UpdateGramRevenueStatus -- ^ The TON Gram revenue earned by the current user has changed. If the Gram transaction screen of the chat is opened, then getTonTransactions may be called to fetch new transactions
    { __status :: Maybe GramRevenueStatus.GramRevenueStatus -- ^ New Gram revenue status
    }
  | UpdateSpeechRecognitionTrial -- ^ The parameters of speech recognition without a Telegram Premium subscription have changed
    { max_media_duration :: Maybe Int -- ^ The maximum allowed duration of media for speech recognition without a Telegram Premium subscription, in seconds
    , weekly_count       :: Maybe Int -- ^ The total number of allowed speech recognitions per week; 0 if none
    , left_count         :: Maybe Int -- ^ Number of remaining speech recognition attempts this week
    , next_reset_date    :: Maybe Int -- ^ Point in time (Unix timestamp) when the weekly number of tries will reset; 0 if unknown
    }
  | UpdateSpeechRecognitionInFile -- ^ Speech in an audio file was partially recognized. The final result will be returned by the corresponding recognizeSpeechInFile request
    { recognition_id :: Maybe Int    -- ^ Identifier of the speech recognition as specified in recognizeSpeechInFile
    , partial_text   :: Maybe T.Text -- ^ Partially recognized text
    }
  | UpdateGroupCallMessageLevels -- ^ The levels of live story group call messages have changed
    { levels :: Maybe [GroupCallMessageLevel.GroupCallMessageLevel] -- ^ New description of the levels in decreasing order of groupCallMessageLevel.min_star_count
    }
  | UpdateDiceEmojis -- ^ The list of supported dice emojis has changed
    { emojis :: Maybe [T.Text] -- ^ The new list of supported dice emojis
    }
  | UpdateStakeDiceState -- ^ The stake dice state has changed
    { ___state :: Maybe StakeDiceState.StakeDiceState -- ^ The new state. The state can be used only if it was received recently enough. Otherwise, a new state must be requested using getStakeDiceState
    }
  | UpdateAnimatedEmojiMessageClicked -- ^ Some animated emoji message was clicked and a big animated sticker must be played if the message is visible on the screen. chatActionWatchingAnimations with the text of the message needs to be sent if the sticker is played
    { chat_id    :: Maybe Int             -- ^ Chat identifier
    , message_id :: Maybe Int             -- ^ Message identifier
    , sticker    :: Maybe Sticker.Sticker -- ^ The animated sticker to be played
    }
  | UpdateAnimationSearchParameters -- ^ The parameters of animation search through the getOption("animation_search_bot_username") bot have changed
    { provider :: Maybe T.Text   -- ^ Name of the animation search provider
    , emojis   :: Maybe [T.Text] -- ^ The new list of emojis suggested for searching
    }
  | UpdateTextCompositionStyles -- ^ The styles supported for text composition have changed
    { styles :: Maybe [TextCompositionStyle.TextCompositionStyle] -- ^ The new list of supported styles
    }
  | UpdateSuggestedActions -- ^ The list of actions suggested to the user has changed
    { added_actions   :: Maybe [SuggestedAction.SuggestedAction] -- ^ Added suggested actions
    , removed_actions :: Maybe [SuggestedAction.SuggestedAction] -- ^ Removed suggested actions
    }
  | UpdateSpeedLimitNotification -- ^ Download or upload file speed for the user was limited, but it can be restored by subscription to Telegram Premium. The notification can be postponed until a file being downloaded or uploaded is visible to the user. Use getOption("premium_download_speedup") or getOption("premium_upload_speedup") to get the expected speedup after subscription to Telegram Premium
    { is_upload :: Maybe Bool -- ^ True, if upload speed was limited; false, if download speed was limited
    }
  | UpdateContactCloseBirthdays -- ^ The list of contacts who had birthdays recently or will have a birthday soon has changed
    { close_birthday_users :: Maybe [CloseBirthdayUser.CloseBirthdayUser] -- ^ List of contact users with close birthdays
    }
  | UpdateAutosaveSettings -- ^ Autosave settings for some type of chats were updated
    { _scope    :: Maybe AutosaveSettingsScope.AutosaveSettingsScope -- ^ Type of chats for which autosave settings were updated
    , _settings :: Maybe ScopeAutosaveSettings.ScopeAutosaveSettings -- ^ The new autosave settings; may be null if the settings are reset to the default
    }
  | UpdateBusinessConnection -- ^ A business connection has changed; for bots only
    { connection :: Maybe BusinessConnection.BusinessConnection -- ^ New data about the connection
    }
  | UpdateNewBusinessMessage -- ^ A new message was added to a business account; for bots only
    { connection_id :: Maybe T.Text                          -- ^ Unique identifier of the business connection
    , __message     :: Maybe BusinessMessage.BusinessMessage -- ^ The new message
    }
  | UpdateBusinessMessageEdited -- ^ A message in a business account was edited; for bots only
    { connection_id :: Maybe T.Text                          -- ^ Unique identifier of the business connection
    , __message     :: Maybe BusinessMessage.BusinessMessage -- ^ The edited message
    }
  | UpdateBusinessMessagesDeleted -- ^ Messages in a business account were deleted; for bots only
    { connection_id :: Maybe T.Text -- ^ Unique identifier of the business connection
    , chat_id       :: Maybe Int    -- ^ Identifier of a chat in the business account in which messages were deleted
    , message_ids   :: Maybe [Int]  -- ^ Unique message identifiers of the deleted messages
    }
  | UpdateNewInlineQuery -- ^ A new incoming inline query; for bots only
    { _id            :: Maybe Int               -- ^ Unique query identifier
    , sender_user_id :: Maybe Int               -- ^ Identifier of the user who sent the query
    , user_location  :: Maybe Location.Location -- ^ User location; may be null
    , chat_type      :: Maybe ChatType.ChatType -- ^ The type of the chat from which the query originated; may be null if unknown
    , query          :: Maybe T.Text            -- ^ Text of the query
    , offset         :: Maybe T.Text            -- ^ Offset of the first entry to return
    }
  | UpdateNewChosenInlineResult -- ^ The user has chosen a result of an inline query; for bots only
    { sender_user_id    :: Maybe Int               -- ^ Identifier of the user who sent the query
    , user_location     :: Maybe Location.Location -- ^ User location; may be null
    , query             :: Maybe T.Text            -- ^ Text of the query
    , result_id         :: Maybe T.Text            -- ^ Identifier of the chosen result
    , inline_message_id :: Maybe T.Text            -- ^ Identifier of the sent inline message, if known
    }
  | UpdateNewGuestQuery -- ^ A new incoming guest query; for bots only
    { _id                :: Maybe Int               -- ^ Unique query identifier
    , message            :: Maybe Message.Message   -- ^ The message with the query
    , reference_messages :: Maybe [Message.Message] -- ^ The list of reference messages
    }
  | UpdateNewCallbackQuery -- ^ A new incoming callback query; for bots only
    { _id            :: Maybe Int                                       -- ^ Unique query identifier
    , sender_user_id :: Maybe Int                                       -- ^ Identifier of the user who sent the query
    , chat_id        :: Maybe Int                                       -- ^ Identifier of the chat where the query was sent
    , message_id     :: Maybe Int                                       -- ^ Identifier of the message from which the query originated
    , chat_instance  :: Maybe Int                                       -- ^ Identifier that uniquely corresponds to the chat to which the message was sent
    , payload        :: Maybe CallbackQueryPayload.CallbackQueryPayload -- ^ Query payload
    }
  | UpdateNewInlineCallbackQuery -- ^ A new incoming callback query from a message sent via a bot; for bots only
    { _id               :: Maybe Int                                       -- ^ Unique query identifier
    , sender_user_id    :: Maybe Int                                       -- ^ Identifier of the user who sent the query
    , inline_message_id :: Maybe T.Text                                    -- ^ Identifier of the inline message from which the query originated
    , chat_instance     :: Maybe Int                                       -- ^ An identifier uniquely corresponding to the chat a message was sent to
    , payload           :: Maybe CallbackQueryPayload.CallbackQueryPayload -- ^ Query payload
    }
  | UpdateNewBusinessCallbackQuery -- ^ A new incoming callback query from a business message; for bots only
    { _id            :: Maybe Int                                       -- ^ Unique query identifier
    , sender_user_id :: Maybe Int                                       -- ^ Identifier of the user who sent the query
    , connection_id  :: Maybe T.Text                                    -- ^ Unique identifier of the business connection
    , __message      :: Maybe BusinessMessage.BusinessMessage           -- ^ The message from the business account from which the query originated
    , chat_instance  :: Maybe Int                                       -- ^ An identifier uniquely corresponding to the chat a message was sent to
    , payload        :: Maybe CallbackQueryPayload.CallbackQueryPayload -- ^ Query payload
    }
  | UpdateNewWidgetQuery -- ^ A new incoming widget query; for bots only
    { _id            :: Maybe Int                             -- ^ Unique query identifier
    , sender_user_id :: Maybe Int                             -- ^ Identifier of the user who sent the query
    , chat_id        :: Maybe Int                             -- ^ Identifier of the chat where the query was sent
    , message_id     :: Maybe Int                             -- ^ Identifier of the message from which the query originated
    , chat_instance  :: Maybe Int                             -- ^ Identifier that uniquely corresponds to the chat to which the message was sent
    , _chat_type     :: Maybe T.Text                          -- ^ Type of the chat to which the message was sent
    , query_type     :: Maybe WidgetQueryType.WidgetQueryType -- ^ Type of the query
    , _data          :: Maybe BS.ByteString                   -- ^ Data of the query
    , widget_id      :: Maybe Int                             -- ^ Identifier of the shared widget from which the query originated; 0 if the widget isn't shared
    , wallet_card    :: Maybe TonWalletCard.TonWalletCard     -- ^ TON wallet card of the user who sent the query; may be null if none
    }
  | UpdateNewInlineWidgetQuery -- ^ A new incoming widget query from a message sent via a bot; for bots only
    { _id               :: Maybe Int                             -- ^ Unique query identifier
    , sender_user_id    :: Maybe Int                             -- ^ Identifier of the user who sent the query
    , inline_message_id :: Maybe T.Text                          -- ^ Identifier of the inline message from which the query originated
    , chat_instance     :: Maybe Int                             -- ^ Identifier that uniquely corresponds to the chat to which the message was sent
    , _chat_type        :: Maybe T.Text                          -- ^ Type of the chat to which the message was sent
    , query_type        :: Maybe WidgetQueryType.WidgetQueryType -- ^ Type of the query
    , _data             :: Maybe BS.ByteString                   -- ^ Data of the query
    , widget_id         :: Maybe Int                             -- ^ Identifier of the shared widget from which the query originated; 0 if the widget isn't shared
    , wallet_card       :: Maybe TonWalletCard.TonWalletCard     -- ^ TON wallet card of the user who sent the query; may be null if none
    }
  | UpdateNewWidgetCopyQuery -- ^ A new incoming widget query from a copy of a shared widget; for bots only
    { _id            :: Maybe Int                             -- ^ Unique query identifier
    , sender_user_id :: Maybe Int                             -- ^ Identifier of the user who sent the query
    , query_type     :: Maybe WidgetQueryType.WidgetQueryType -- ^ Type of the query
    , _data          :: Maybe BS.ByteString                   -- ^ Data of the query
    , widget_id      :: Maybe Int                             -- ^ Identifier of the shared widget from which the query originated
    , wallet_card    :: Maybe TonWalletCard.TonWalletCard     -- ^ TON wallet card of the user who sent the query; may be null if none
    }
  | UpdateNewBotProfileWidgetQuery -- ^ A new incoming query from the profile widget of the bot; for bots only
    { _id            :: Maybe Int                             -- ^ Unique query identifier
    , sender_user_id :: Maybe Int                             -- ^ Identifier of the user who sent the query
    , query_type     :: Maybe WidgetQueryType.WidgetQueryType -- ^ Type of the query
    , _data          :: Maybe BS.ByteString                   -- ^ Data of the query
    , wallet_card    :: Maybe TonWalletCard.TonWalletCard     -- ^ TON wallet card of the user who sent the query; may be null if none
    }
  | UpdateNewShippingQuery -- ^ A new incoming shipping query; for bots only. Only for invoices with a flexible price
    { _id              :: Maybe Int             -- ^ Unique query identifier
    , sender_user_id   :: Maybe Int             -- ^ Identifier of the user who sent the query
    , invoice_payload  :: Maybe T.Text          -- ^ Invoice payload
    , shipping_address :: Maybe Address.Address -- ^ User shipping address
    }
  | UpdateNewPreCheckoutQuery -- ^ A new incoming pre-checkout query; for bots only. Contains full information about a checkout
    { _id                :: Maybe Int                 -- ^ Unique query identifier
    , sender_user_id     :: Maybe Int                 -- ^ Identifier of the user who sent the query
    , currency           :: Maybe T.Text              -- ^ Currency for the product price
    , total_amount       :: Maybe Int                 -- ^ Total price for the product, in the smallest units of the currency
    , _invoice_payload   :: Maybe BS.ByteString       -- ^ Invoice payload
    , shipping_option_id :: Maybe T.Text              -- ^ Identifier of a shipping option chosen by the user; may be empty if not applicable
    , order_info         :: Maybe OrderInfo.OrderInfo -- ^ Information about the order; may be null
    }
  | UpdateNewCustomEvent -- ^ A new incoming event; for bots only
    { event :: Maybe T.Text -- ^ A JSON-serialized event
    }
  | UpdateNewCustomQuery -- ^ A new incoming query; for bots only
    { _id     :: Maybe Int    -- ^ The query identifier
    , __data  :: Maybe T.Text -- ^ JSON-serialized query data
    , timeout :: Maybe Int    -- ^ Query timeout
    }
  | UpdateUserSubscription -- ^ The subscription of a user to the bot was changed; for bots only
    { user_id           :: Maybe Int    -- ^ Identifier of the user
    , _payload          :: Maybe T.Text -- ^ Bot-specified subscription invoice payload
    , is_canceled       :: Maybe Bool   -- ^ True, if the subscription was canceled
    , is_restored       :: Maybe Bool   -- ^ True, if the subscription was restored
    , is_payment_failed :: Maybe Bool   -- ^ True, if the payment for the subscription has failed
    }
  | UpdatePoll -- ^ A poll was updated; for bots only
    { poll :: Maybe Poll.Poll -- ^ New data about the poll
    }
  | UpdatePollAnswer -- ^ A user changed the answer to a poll; for bots only
    { poll_id          :: Maybe Int                         -- ^ Unique poll identifier
    , voter_id         :: Maybe MessageSender.MessageSender -- ^ Identifier of the message sender that changed the answer to the poll
    , option_ids       :: Maybe [T.Text]                    -- ^ Unique identifiers of answer options that were chosen by the user
    , option_positions :: Maybe [Int]                       -- ^ 0-based identifiers of answer options that were chosen by the user
    }
  | UpdateManagedBot -- ^ A bot that can be managed by the current bot was created or updated; for bots only
    { user_id     :: Maybe Int -- ^ Identifier of the user who created the bot
    , bot_user_id :: Maybe Int -- ^ Identifier of the created managed bot
    }
  | UpdateChatMember -- ^ User rights changed in a chat; for bots only
    { chat_id                     :: Maybe Int                           -- ^ Chat identifier
    , actor_user_id               :: Maybe Int                           -- ^ Identifier of the user changing the rights
    , date                        :: Maybe Int                           -- ^ Point in time (Unix timestamp) when the user rights were changed
    , invite_link                 :: Maybe ChatInviteLink.ChatInviteLink -- ^ If the user has joined the chat using an invite link, the invite link; may be null
    , via_join_request            :: Maybe Bool                          -- ^ True, if the user has joined the chat after sending a join request and being approved by an administrator
    , via_chat_folder_invite_link :: Maybe Bool                          -- ^ True, if the user has joined the chat using an invite link for a chat folder
    , old_chat_member             :: Maybe ChatMember.ChatMember         -- ^ Previous chat member
    , new_chat_member             :: Maybe ChatMember.ChatMember         -- ^ New chat member
    }
  | UpdateNewChatJoinRequest -- ^ A user sent a join request to a chat; for bots only
    { chat_id      :: Maybe Int                             -- ^ Chat identifier
    , request      :: Maybe ChatJoinRequest.ChatJoinRequest -- ^ Join request
    , user_chat_id :: Maybe Int                             -- ^ Chat identifier of the private chat with the user
    , invite_link  :: Maybe ChatInviteLink.ChatInviteLink   -- ^ The invite link that was used to send the join request; may be null
    , query_id     :: Maybe Int                             -- ^ Identifier of the join request query, which can be used in answerChatJoinRequestQuery; 0 if none
    }
  | UpdateChatBoost -- ^ A chat boost has changed; for bots only
    { chat_id :: Maybe Int                 -- ^ Chat identifier
    , boost   :: Maybe ChatBoost.ChatBoost -- ^ New information about the boost
    }
  | UpdateMessageReaction -- ^ A user changed their reactions on a message with public reactions; for bots only
    { chat_id            :: Maybe Int                         -- ^ Chat identifier
    , message_id         :: Maybe Int                         -- ^ Message identifier
    , actor_id           :: Maybe MessageSender.MessageSender -- ^ Identifier of the user or chat that changed reactions
    , date               :: Maybe Int                         -- ^ Point in time (Unix timestamp) when the reactions were changed
    , old_reaction_types :: Maybe [ReactionType.ReactionType] -- ^ Old list of chosen reactions
    , new_reaction_types :: Maybe [ReactionType.ReactionType] -- ^ New list of chosen reactions
    }
  | UpdateMessageReactions -- ^ Reactions added to a message with anonymous reactions have changed; for bots only
    { chat_id    :: Maybe Int                               -- ^ Chat identifier
    , message_id :: Maybe Int                               -- ^ Message identifier
    , date       :: Maybe Int                               -- ^ Point in time (Unix timestamp) when the reactions were changed
    , reactions  :: Maybe [MessageReaction.MessageReaction] -- ^ The list of reactions added to the message
    }
  | UpdatePaidMediaPurchased -- ^ Paid media were purchased by a user; for bots only
    { user_id  :: Maybe Int    -- ^ User identifier
    , _payload :: Maybe T.Text -- ^ Bot-specified payload for the paid media
    }
  deriving (Eq, Show)

instance I.ShortShow Update where
  shortShow UpdateAuthorizationState
    { authorization_state = authorization_state_
    }
      = "UpdateAuthorizationState"
        ++ I.cc
        [ "authorization_state" `I.p` authorization_state_
        ]
  shortShow UpdateNewMessage
    { message = message_
    }
      = "UpdateNewMessage"
        ++ I.cc
        [ "message" `I.p` message_
        ]
  shortShow UpdateMessageSendAcknowledged
    { chat_id    = chat_id_
    , message_id = message_id_
    }
      = "UpdateMessageSendAcknowledged"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        ]
  shortShow UpdateMessageSendSucceeded
    { message        = message_
    , old_message_id = old_message_id_
    }
      = "UpdateMessageSendSucceeded"
        ++ I.cc
        [ "message"        `I.p` message_
        , "old_message_id" `I.p` old_message_id_
        ]
  shortShow UpdateMessageSendFailed
    { message        = message_
    , old_message_id = old_message_id_
    , _error         = _error_
    }
      = "UpdateMessageSendFailed"
        ++ I.cc
        [ "message"        `I.p` message_
        , "old_message_id" `I.p` old_message_id_
        , "_error"         `I.p` _error_
        ]
  shortShow UpdateMessageContent
    { chat_id     = chat_id_
    , message_id  = message_id_
    , new_content = new_content_
    }
      = "UpdateMessageContent"
        ++ I.cc
        [ "chat_id"     `I.p` chat_id_
        , "message_id"  `I.p` message_id_
        , "new_content" `I.p` new_content_
        ]
  shortShow UpdateMessageEphemeralContent
    { chat_id           = chat_id_
    , message_id        = message_id_
    , ephemeral_content = ephemeral_content_
    }
      = "UpdateMessageEphemeralContent"
        ++ I.cc
        [ "chat_id"           `I.p` chat_id_
        , "message_id"        `I.p` message_id_
        , "ephemeral_content" `I.p` ephemeral_content_
        ]
  shortShow UpdateMessageEdited
    { chat_id      = chat_id_
    , message_id   = message_id_
    , edit_date    = edit_date_
    , reply_markup = reply_markup_
    }
      = "UpdateMessageEdited"
        ++ I.cc
        [ "chat_id"      `I.p` chat_id_
        , "message_id"   `I.p` message_id_
        , "edit_date"    `I.p` edit_date_
        , "reply_markup" `I.p` reply_markup_
        ]
  shortShow UpdateMessageIsPinned
    { chat_id    = chat_id_
    , message_id = message_id_
    , is_pinned  = is_pinned_
    }
      = "UpdateMessageIsPinned"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        , "is_pinned"  `I.p` is_pinned_
        ]
  shortShow UpdateMessageInteractionInfo
    { chat_id          = chat_id_
    , message_id       = message_id_
    , interaction_info = interaction_info_
    }
      = "UpdateMessageInteractionInfo"
        ++ I.cc
        [ "chat_id"          `I.p` chat_id_
        , "message_id"       `I.p` message_id_
        , "interaction_info" `I.p` interaction_info_
        ]
  shortShow UpdateMessageContentOpened
    { chat_id    = chat_id_
    , message_id = message_id_
    }
      = "UpdateMessageContentOpened"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        ]
  shortShow UpdateMessageMentionRead
    { chat_id              = chat_id_
    , message_id           = message_id_
    , unread_mention_count = unread_mention_count_
    }
      = "UpdateMessageMentionRead"
        ++ I.cc
        [ "chat_id"              `I.p` chat_id_
        , "message_id"           `I.p` message_id_
        , "unread_mention_count" `I.p` unread_mention_count_
        ]
  shortShow UpdateMessageUnreadReactions
    { chat_id               = chat_id_
    , message_id            = message_id_
    , unread_reactions      = unread_reactions_
    , unread_reaction_count = unread_reaction_count_
    }
      = "UpdateMessageUnreadReactions"
        ++ I.cc
        [ "chat_id"               `I.p` chat_id_
        , "message_id"            `I.p` message_id_
        , "unread_reactions"      `I.p` unread_reactions_
        , "unread_reaction_count" `I.p` unread_reaction_count_
        ]
  shortShow UpdateMessageContainsUnreadPollVotes
    { chat_id                    = chat_id_
    , message_id                 = message_id_
    , contains_unread_poll_votes = contains_unread_poll_votes_
    , unread_poll_vote_count     = unread_poll_vote_count_
    }
      = "UpdateMessageContainsUnreadPollVotes"
        ++ I.cc
        [ "chat_id"                    `I.p` chat_id_
        , "message_id"                 `I.p` message_id_
        , "contains_unread_poll_votes" `I.p` contains_unread_poll_votes_
        , "unread_poll_vote_count"     `I.p` unread_poll_vote_count_
        ]
  shortShow UpdateMessageFactCheck
    { chat_id    = chat_id_
    , message_id = message_id_
    , fact_check = fact_check_
    }
      = "UpdateMessageFactCheck"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        , "fact_check" `I.p` fact_check_
        ]
  shortShow UpdateMessageSuggestedPostInfo
    { chat_id             = chat_id_
    , message_id          = message_id_
    , suggested_post_info = suggested_post_info_
    }
      = "UpdateMessageSuggestedPostInfo"
        ++ I.cc
        [ "chat_id"             `I.p` chat_id_
        , "message_id"          `I.p` message_id_
        , "suggested_post_info" `I.p` suggested_post_info_
        ]
  shortShow UpdateMessageLiveLocationViewed
    { chat_id    = chat_id_
    , message_id = message_id_
    }
      = "UpdateMessageLiveLocationViewed"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        ]
  shortShow UpdateVideoPublished
    { chat_id    = chat_id_
    , message_id = message_id_
    }
      = "UpdateVideoPublished"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        ]
  shortShow UpdateNewChat
    { chat = chat_
    }
      = "UpdateNewChat"
        ++ I.cc
        [ "chat" `I.p` chat_
        ]
  shortShow UpdateChatTitle
    { chat_id = chat_id_
    , title   = title_
    }
      = "UpdateChatTitle"
        ++ I.cc
        [ "chat_id" `I.p` chat_id_
        , "title"   `I.p` title_
        ]
  shortShow UpdateChatPhoto
    { chat_id = chat_id_
    , photo   = photo_
    }
      = "UpdateChatPhoto"
        ++ I.cc
        [ "chat_id" `I.p` chat_id_
        , "photo"   `I.p` photo_
        ]
  shortShow UpdateChatAccentColors
    { chat_id                            = chat_id_
    , accent_color_id                    = accent_color_id_
    , background_custom_emoji_id         = background_custom_emoji_id_
    , upgraded_gift_colors               = upgraded_gift_colors_
    , profile_accent_color_id            = profile_accent_color_id_
    , profile_background_custom_emoji_id = profile_background_custom_emoji_id_
    }
      = "UpdateChatAccentColors"
        ++ I.cc
        [ "chat_id"                            `I.p` chat_id_
        , "accent_color_id"                    `I.p` accent_color_id_
        , "background_custom_emoji_id"         `I.p` background_custom_emoji_id_
        , "upgraded_gift_colors"               `I.p` upgraded_gift_colors_
        , "profile_accent_color_id"            `I.p` profile_accent_color_id_
        , "profile_background_custom_emoji_id" `I.p` profile_background_custom_emoji_id_
        ]
  shortShow UpdateChatPermissions
    { chat_id     = chat_id_
    , permissions = permissions_
    }
      = "UpdateChatPermissions"
        ++ I.cc
        [ "chat_id"     `I.p` chat_id_
        , "permissions" `I.p` permissions_
        ]
  shortShow UpdateChatLastMessage
    { chat_id      = chat_id_
    , last_message = last_message_
    , positions    = positions_
    }
      = "UpdateChatLastMessage"
        ++ I.cc
        [ "chat_id"      `I.p` chat_id_
        , "last_message" `I.p` last_message_
        , "positions"    `I.p` positions_
        ]
  shortShow UpdateChatPosition
    { chat_id  = chat_id_
    , position = position_
    }
      = "UpdateChatPosition"
        ++ I.cc
        [ "chat_id"  `I.p` chat_id_
        , "position" `I.p` position_
        ]
  shortShow UpdateChatAddedToList
    { chat_id   = chat_id_
    , chat_list = chat_list_
    }
      = "UpdateChatAddedToList"
        ++ I.cc
        [ "chat_id"   `I.p` chat_id_
        , "chat_list" `I.p` chat_list_
        ]
  shortShow UpdateChatRemovedFromList
    { chat_id   = chat_id_
    , chat_list = chat_list_
    }
      = "UpdateChatRemovedFromList"
        ++ I.cc
        [ "chat_id"   `I.p` chat_id_
        , "chat_list" `I.p` chat_list_
        ]
  shortShow UpdateChatReadInbox
    { chat_id                    = chat_id_
    , last_read_inbox_message_id = last_read_inbox_message_id_
    , unread_count               = unread_count_
    }
      = "UpdateChatReadInbox"
        ++ I.cc
        [ "chat_id"                    `I.p` chat_id_
        , "last_read_inbox_message_id" `I.p` last_read_inbox_message_id_
        , "unread_count"               `I.p` unread_count_
        ]
  shortShow UpdateChatReadOutbox
    { chat_id                     = chat_id_
    , last_read_outbox_message_id = last_read_outbox_message_id_
    }
      = "UpdateChatReadOutbox"
        ++ I.cc
        [ "chat_id"                     `I.p` chat_id_
        , "last_read_outbox_message_id" `I.p` last_read_outbox_message_id_
        ]
  shortShow UpdateChatActionBar
    { chat_id    = chat_id_
    , action_bar = action_bar_
    }
      = "UpdateChatActionBar"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "action_bar" `I.p` action_bar_
        ]
  shortShow UpdateChatBusinessBotManageBar
    { chat_id                 = chat_id_
    , business_bot_manage_bar = business_bot_manage_bar_
    }
      = "UpdateChatBusinessBotManageBar"
        ++ I.cc
        [ "chat_id"                 `I.p` chat_id_
        , "business_bot_manage_bar" `I.p` business_bot_manage_bar_
        ]
  shortShow UpdateChatAvailableReactions
    { chat_id             = chat_id_
    , available_reactions = available_reactions_
    }
      = "UpdateChatAvailableReactions"
        ++ I.cc
        [ "chat_id"             `I.p` chat_id_
        , "available_reactions" `I.p` available_reactions_
        ]
  shortShow UpdateChatDraftMessage
    { chat_id       = chat_id_
    , draft_message = draft_message_
    , positions     = positions_
    }
      = "UpdateChatDraftMessage"
        ++ I.cc
        [ "chat_id"       `I.p` chat_id_
        , "draft_message" `I.p` draft_message_
        , "positions"     `I.p` positions_
        ]
  shortShow UpdateChatTextCompositionParameters
    { chat_id                     = chat_id_
    , text_composition_parameters = text_composition_parameters_
    }
      = "UpdateChatTextCompositionParameters"
        ++ I.cc
        [ "chat_id"                     `I.p` chat_id_
        , "text_composition_parameters" `I.p` text_composition_parameters_
        ]
  shortShow UpdateChatEmojiStatus
    { chat_id      = chat_id_
    , emoji_status = emoji_status_
    }
      = "UpdateChatEmojiStatus"
        ++ I.cc
        [ "chat_id"      `I.p` chat_id_
        , "emoji_status" `I.p` emoji_status_
        ]
  shortShow UpdateChatMessageSender
    { chat_id           = chat_id_
    , message_sender_id = message_sender_id_
    }
      = "UpdateChatMessageSender"
        ++ I.cc
        [ "chat_id"           `I.p` chat_id_
        , "message_sender_id" `I.p` message_sender_id_
        ]
  shortShow UpdateChatMessageAutoDeleteTime
    { chat_id                  = chat_id_
    , message_auto_delete_time = message_auto_delete_time_
    }
      = "UpdateChatMessageAutoDeleteTime"
        ++ I.cc
        [ "chat_id"                  `I.p` chat_id_
        , "message_auto_delete_time" `I.p` message_auto_delete_time_
        ]
  shortShow UpdateChatNotificationSettings
    { chat_id               = chat_id_
    , notification_settings = notification_settings_
    }
      = "UpdateChatNotificationSettings"
        ++ I.cc
        [ "chat_id"               `I.p` chat_id_
        , "notification_settings" `I.p` notification_settings_
        ]
  shortShow UpdateChatPendingJoinRequests
    { chat_id               = chat_id_
    , pending_join_requests = pending_join_requests_
    }
      = "UpdateChatPendingJoinRequests"
        ++ I.cc
        [ "chat_id"               `I.p` chat_id_
        , "pending_join_requests" `I.p` pending_join_requests_
        ]
  shortShow UpdateChatReplyMarkup
    { chat_id              = chat_id_
    , reply_markup_message = reply_markup_message_
    }
      = "UpdateChatReplyMarkup"
        ++ I.cc
        [ "chat_id"              `I.p` chat_id_
        , "reply_markup_message" `I.p` reply_markup_message_
        ]
  shortShow UpdateChatBackground
    { chat_id    = chat_id_
    , background = background_
    }
      = "UpdateChatBackground"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "background" `I.p` background_
        ]
  shortShow UpdateChatTheme
    { chat_id = chat_id_
    , theme   = theme_
    }
      = "UpdateChatTheme"
        ++ I.cc
        [ "chat_id" `I.p` chat_id_
        , "theme"   `I.p` theme_
        ]
  shortShow UpdateChatUnreadMentionCount
    { chat_id              = chat_id_
    , unread_mention_count = unread_mention_count_
    }
      = "UpdateChatUnreadMentionCount"
        ++ I.cc
        [ "chat_id"              `I.p` chat_id_
        , "unread_mention_count" `I.p` unread_mention_count_
        ]
  shortShow UpdateChatUnreadReactionCount
    { chat_id               = chat_id_
    , unread_reaction_count = unread_reaction_count_
    }
      = "UpdateChatUnreadReactionCount"
        ++ I.cc
        [ "chat_id"               `I.p` chat_id_
        , "unread_reaction_count" `I.p` unread_reaction_count_
        ]
  shortShow UpdateChatUnreadPollVoteCount
    { chat_id                = chat_id_
    , unread_poll_vote_count = unread_poll_vote_count_
    }
      = "UpdateChatUnreadPollVoteCount"
        ++ I.cc
        [ "chat_id"                `I.p` chat_id_
        , "unread_poll_vote_count" `I.p` unread_poll_vote_count_
        ]
  shortShow UpdateChatVideoChat
    { chat_id    = chat_id_
    , video_chat = video_chat_
    }
      = "UpdateChatVideoChat"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "video_chat" `I.p` video_chat_
        ]
  shortShow UpdateChatDefaultDisableNotification
    { chat_id                      = chat_id_
    , default_disable_notification = default_disable_notification_
    }
      = "UpdateChatDefaultDisableNotification"
        ++ I.cc
        [ "chat_id"                      `I.p` chat_id_
        , "default_disable_notification" `I.p` default_disable_notification_
        ]
  shortShow UpdateChatHasProtectedContent
    { chat_id               = chat_id_
    , has_protected_content = has_protected_content_
    }
      = "UpdateChatHasProtectedContent"
        ++ I.cc
        [ "chat_id"               `I.p` chat_id_
        , "has_protected_content" `I.p` has_protected_content_
        ]
  shortShow UpdateChatIsTranslatable
    { chat_id         = chat_id_
    , is_translatable = is_translatable_
    }
      = "UpdateChatIsTranslatable"
        ++ I.cc
        [ "chat_id"         `I.p` chat_id_
        , "is_translatable" `I.p` is_translatable_
        ]
  shortShow UpdateChatIsMarkedAsUnread
    { chat_id             = chat_id_
    , is_marked_as_unread = is_marked_as_unread_
    }
      = "UpdateChatIsMarkedAsUnread"
        ++ I.cc
        [ "chat_id"             `I.p` chat_id_
        , "is_marked_as_unread" `I.p` is_marked_as_unread_
        ]
  shortShow UpdateChatIsMarkedAsSpam
    { chat_id           = chat_id_
    , is_marked_as_spam = is_marked_as_spam_
    }
      = "UpdateChatIsMarkedAsSpam"
        ++ I.cc
        [ "chat_id"           `I.p` chat_id_
        , "is_marked_as_spam" `I.p` is_marked_as_spam_
        ]
  shortShow UpdateChatViewAsTopics
    { chat_id        = chat_id_
    , view_as_topics = view_as_topics_
    }
      = "UpdateChatViewAsTopics"
        ++ I.cc
        [ "chat_id"        `I.p` chat_id_
        , "view_as_topics" `I.p` view_as_topics_
        ]
  shortShow UpdateChatBlockList
    { chat_id    = chat_id_
    , block_list = block_list_
    }
      = "UpdateChatBlockList"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "block_list" `I.p` block_list_
        ]
  shortShow UpdateChatHasScheduledMessages
    { chat_id                = chat_id_
    , has_scheduled_messages = has_scheduled_messages_
    }
      = "UpdateChatHasScheduledMessages"
        ++ I.cc
        [ "chat_id"                `I.p` chat_id_
        , "has_scheduled_messages" `I.p` has_scheduled_messages_
        ]
  shortShow UpdateChatHasWelcomeMessages
    { chat_id              = chat_id_
    , has_welcome_messages = has_welcome_messages_
    }
      = "UpdateChatHasWelcomeMessages"
        ++ I.cc
        [ "chat_id"              `I.p` chat_id_
        , "has_welcome_messages" `I.p` has_welcome_messages_
        ]
  shortShow UpdateChatFolders
    { chat_folders            = chat_folders_
    , main_chat_list_position = main_chat_list_position_
    , are_tags_enabled        = are_tags_enabled_
    }
      = "UpdateChatFolders"
        ++ I.cc
        [ "chat_folders"            `I.p` chat_folders_
        , "main_chat_list_position" `I.p` main_chat_list_position_
        , "are_tags_enabled"        `I.p` are_tags_enabled_
        ]
  shortShow UpdateNewsfeedReadPosition
    { chat_folder_id = chat_folder_id_
    , read_position  = read_position_
    }
      = "UpdateNewsfeedReadPosition"
        ++ I.cc
        [ "chat_folder_id" `I.p` chat_folder_id_
        , "read_position"  `I.p` read_position_
        ]
  shortShow UpdateChatOnlineMemberCount
    { chat_id             = chat_id_
    , online_member_count = online_member_count_
    }
      = "UpdateChatOnlineMemberCount"
        ++ I.cc
        [ "chat_id"             `I.p` chat_id_
        , "online_member_count" `I.p` online_member_count_
        ]
  shortShow UpdateSavedMessagesTopic
    { topic = topic_
    }
      = "UpdateSavedMessagesTopic"
        ++ I.cc
        [ "topic" `I.p` topic_
        ]
  shortShow UpdateSavedMessagesTopicCount
    { topic_count = topic_count_
    }
      = "UpdateSavedMessagesTopicCount"
        ++ I.cc
        [ "topic_count" `I.p` topic_count_
        ]
  shortShow UpdateDirectMessagesChatTopic
    { _topic = _topic_
    }
      = "UpdateDirectMessagesChatTopic"
        ++ I.cc
        [ "_topic" `I.p` _topic_
        ]
  shortShow UpdateTopicMessageCount
    { chat_id       = chat_id_
    , topic_id      = topic_id_
    , message_count = message_count_
    }
      = "UpdateTopicMessageCount"
        ++ I.cc
        [ "chat_id"       `I.p` chat_id_
        , "topic_id"      `I.p` topic_id_
        , "message_count" `I.p` message_count_
        ]
  shortShow UpdateQuickReplyShortcut
    { shortcut = shortcut_
    }
      = "UpdateQuickReplyShortcut"
        ++ I.cc
        [ "shortcut" `I.p` shortcut_
        ]
  shortShow UpdateQuickReplyShortcutDeleted
    { shortcut_id = shortcut_id_
    }
      = "UpdateQuickReplyShortcutDeleted"
        ++ I.cc
        [ "shortcut_id" `I.p` shortcut_id_
        ]
  shortShow UpdateQuickReplyShortcuts
    { shortcut_ids = shortcut_ids_
    }
      = "UpdateQuickReplyShortcuts"
        ++ I.cc
        [ "shortcut_ids" `I.p` shortcut_ids_
        ]
  shortShow UpdateQuickReplyShortcutMessages
    { shortcut_id = shortcut_id_
    , messages    = messages_
    }
      = "UpdateQuickReplyShortcutMessages"
        ++ I.cc
        [ "shortcut_id" `I.p` shortcut_id_
        , "messages"    `I.p` messages_
        ]
  shortShow UpdateChatWelcomeMessages
    { chat_id   = chat_id_
    , _messages = _messages_
    }
      = "UpdateChatWelcomeMessages"
        ++ I.cc
        [ "chat_id"   `I.p` chat_id_
        , "_messages" `I.p` _messages_
        ]
  shortShow UpdateForumTopicInfo
    { info = info_
    }
      = "UpdateForumTopicInfo"
        ++ I.cc
        [ "info" `I.p` info_
        ]
  shortShow UpdateForumTopic
    { chat_id                     = chat_id_
    , forum_topic_id              = forum_topic_id_
    , is_pinned                   = is_pinned_
    , last_read_inbox_message_id  = last_read_inbox_message_id_
    , last_read_outbox_message_id = last_read_outbox_message_id_
    , unread_mention_count        = unread_mention_count_
    , unread_reaction_count       = unread_reaction_count_
    , unread_poll_vote_count      = unread_poll_vote_count_
    , notification_settings       = notification_settings_
    , draft_message               = draft_message_
    }
      = "UpdateForumTopic"
        ++ I.cc
        [ "chat_id"                     `I.p` chat_id_
        , "forum_topic_id"              `I.p` forum_topic_id_
        , "is_pinned"                   `I.p` is_pinned_
        , "last_read_inbox_message_id"  `I.p` last_read_inbox_message_id_
        , "last_read_outbox_message_id" `I.p` last_read_outbox_message_id_
        , "unread_mention_count"        `I.p` unread_mention_count_
        , "unread_reaction_count"       `I.p` unread_reaction_count_
        , "unread_poll_vote_count"      `I.p` unread_poll_vote_count_
        , "notification_settings"       `I.p` notification_settings_
        , "draft_message"               `I.p` draft_message_
        ]
  shortShow UpdateScopeNotificationSettings
    { scope                  = scope_
    , _notification_settings = _notification_settings_
    }
      = "UpdateScopeNotificationSettings"
        ++ I.cc
        [ "scope"                  `I.p` scope_
        , "_notification_settings" `I.p` _notification_settings_
        ]
  shortShow UpdateReactionNotificationSettings
    { __notification_settings = __notification_settings_
    }
      = "UpdateReactionNotificationSettings"
        ++ I.cc
        [ "__notification_settings" `I.p` __notification_settings_
        ]
  shortShow UpdateNotification
    { notification_group_id = notification_group_id_
    , notification          = notification_
    }
      = "UpdateNotification"
        ++ I.cc
        [ "notification_group_id" `I.p` notification_group_id_
        , "notification"          `I.p` notification_
        ]
  shortShow UpdateNotificationGroup
    { notification_group_id         = notification_group_id_
    , _type                         = _type_
    , chat_id                       = chat_id_
    , notification_settings_chat_id = notification_settings_chat_id_
    , notification_sound_id         = notification_sound_id_
    , total_count                   = total_count_
    , added_notifications           = added_notifications_
    , removed_notification_ids      = removed_notification_ids_
    }
      = "UpdateNotificationGroup"
        ++ I.cc
        [ "notification_group_id"         `I.p` notification_group_id_
        , "_type"                         `I.p` _type_
        , "chat_id"                       `I.p` chat_id_
        , "notification_settings_chat_id" `I.p` notification_settings_chat_id_
        , "notification_sound_id"         `I.p` notification_sound_id_
        , "total_count"                   `I.p` total_count_
        , "added_notifications"           `I.p` added_notifications_
        , "removed_notification_ids"      `I.p` removed_notification_ids_
        ]
  shortShow UpdateActiveNotifications
    { groups = groups_
    }
      = "UpdateActiveNotifications"
        ++ I.cc
        [ "groups" `I.p` groups_
        ]
  shortShow UpdateHavePendingNotifications
    { have_delayed_notifications    = have_delayed_notifications_
    , have_unreceived_notifications = have_unreceived_notifications_
    }
      = "UpdateHavePendingNotifications"
        ++ I.cc
        [ "have_delayed_notifications"    `I.p` have_delayed_notifications_
        , "have_unreceived_notifications" `I.p` have_unreceived_notifications_
        ]
  shortShow UpdateDeleteMessages
    { chat_id      = chat_id_
    , message_ids  = message_ids_
    , is_permanent = is_permanent_
    , from_cache   = from_cache_
    }
      = "UpdateDeleteMessages"
        ++ I.cc
        [ "chat_id"      `I.p` chat_id_
        , "message_ids"  `I.p` message_ids_
        , "is_permanent" `I.p` is_permanent_
        , "from_cache"   `I.p` from_cache_
        ]
  shortShow UpdateChatAction
    { chat_id   = chat_id_
    , topic_id  = topic_id_
    , sender_id = sender_id_
    , action    = action_
    }
      = "UpdateChatAction"
        ++ I.cc
        [ "chat_id"   `I.p` chat_id_
        , "topic_id"  `I.p` topic_id_
        , "sender_id" `I.p` sender_id_
        , "action"    `I.p` action_
        ]
  shortShow UpdatePendingMessage
    { chat_id        = chat_id_
    , forum_topic_id = forum_topic_id_
    , draft_id       = draft_id_
    , can_stop       = can_stop_
    , keep_on_stop   = keep_on_stop_
    , content        = content_
    }
      = "UpdatePendingMessage"
        ++ I.cc
        [ "chat_id"        `I.p` chat_id_
        , "forum_topic_id" `I.p` forum_topic_id_
        , "draft_id"       `I.p` draft_id_
        , "can_stop"       `I.p` can_stop_
        , "keep_on_stop"   `I.p` keep_on_stop_
        , "content"        `I.p` content_
        ]
  shortShow UpdateStopMessageDraft
    { chat_id        = chat_id_
    , forum_topic_id = forum_topic_id_
    , draft_id       = draft_id_
    }
      = "UpdateStopMessageDraft"
        ++ I.cc
        [ "chat_id"        `I.p` chat_id_
        , "forum_topic_id" `I.p` forum_topic_id_
        , "draft_id"       `I.p` draft_id_
        ]
  shortShow UpdateCommunity
    { community = community_
    }
      = "UpdateCommunity"
        ++ I.cc
        [ "community" `I.p` community_
        ]
  shortShow UpdateUserStatus
    { user_id = user_id_
    , status  = status_
    }
      = "UpdateUserStatus"
        ++ I.cc
        [ "user_id" `I.p` user_id_
        , "status"  `I.p` status_
        ]
  shortShow UpdateUser
    { user = user_
    }
      = "UpdateUser"
        ++ I.cc
        [ "user" `I.p` user_
        ]
  shortShow UpdateBasicGroup
    { basic_group = basic_group_
    }
      = "UpdateBasicGroup"
        ++ I.cc
        [ "basic_group" `I.p` basic_group_
        ]
  shortShow UpdateSupergroup
    { supergroup = supergroup_
    }
      = "UpdateSupergroup"
        ++ I.cc
        [ "supergroup" `I.p` supergroup_
        ]
  shortShow UpdateSecretChat
    { secret_chat = secret_chat_
    }
      = "UpdateSecretChat"
        ++ I.cc
        [ "secret_chat" `I.p` secret_chat_
        ]
  shortShow UpdateUserFullInfo
    { user_id        = user_id_
    , user_full_info = user_full_info_
    }
      = "UpdateUserFullInfo"
        ++ I.cc
        [ "user_id"        `I.p` user_id_
        , "user_full_info" `I.p` user_full_info_
        ]
  shortShow UpdateBasicGroupFullInfo
    { basic_group_id        = basic_group_id_
    , basic_group_full_info = basic_group_full_info_
    }
      = "UpdateBasicGroupFullInfo"
        ++ I.cc
        [ "basic_group_id"        `I.p` basic_group_id_
        , "basic_group_full_info" `I.p` basic_group_full_info_
        ]
  shortShow UpdateSupergroupFullInfo
    { supergroup_id        = supergroup_id_
    , supergroup_full_info = supergroup_full_info_
    }
      = "UpdateSupergroupFullInfo"
        ++ I.cc
        [ "supergroup_id"        `I.p` supergroup_id_
        , "supergroup_full_info" `I.p` supergroup_full_info_
        ]
  shortShow UpdateCommunityFullInfo
    { community_id        = community_id_
    , community_full_info = community_full_info_
    }
      = "UpdateCommunityFullInfo"
        ++ I.cc
        [ "community_id"        `I.p` community_id_
        , "community_full_info" `I.p` community_full_info_
        ]
  shortShow UpdateServiceNotification
    { __type  = __type_
    , content = content_
    }
      = "UpdateServiceNotification"
        ++ I.cc
        [ "__type"  `I.p` __type_
        , "content" `I.p` content_
        ]
  shortShow UpdateNewOauthRequest
    { domain   = domain_
    , location = location_
    , url      = url_
    }
      = "UpdateNewOauthRequest"
        ++ I.cc
        [ "domain"   `I.p` domain_
        , "location" `I.p` location_
        , "url"      `I.p` url_
        ]
  shortShow UpdateFile
    { file = file_
    }
      = "UpdateFile"
        ++ I.cc
        [ "file" `I.p` file_
        ]
  shortShow UpdateFileGenerationStart
    { generation_id    = generation_id_
    , original_path    = original_path_
    , destination_path = destination_path_
    , conversion       = conversion_
    }
      = "UpdateFileGenerationStart"
        ++ I.cc
        [ "generation_id"    `I.p` generation_id_
        , "original_path"    `I.p` original_path_
        , "destination_path" `I.p` destination_path_
        , "conversion"       `I.p` conversion_
        ]
  shortShow UpdateFileGenerationStop
    { generation_id = generation_id_
    }
      = "UpdateFileGenerationStop"
        ++ I.cc
        [ "generation_id" `I.p` generation_id_
        ]
  shortShow UpdateFileDownloads
    { total_size      = total_size_
    , total_count     = total_count_
    , downloaded_size = downloaded_size_
    }
      = "UpdateFileDownloads"
        ++ I.cc
        [ "total_size"      `I.p` total_size_
        , "total_count"     `I.p` total_count_
        , "downloaded_size" `I.p` downloaded_size_
        ]
  shortShow UpdateFileAddedToDownloads
    { file_download = file_download_
    , counts        = counts_
    }
      = "UpdateFileAddedToDownloads"
        ++ I.cc
        [ "file_download" `I.p` file_download_
        , "counts"        `I.p` counts_
        ]
  shortShow UpdateFileDownload
    { file_id       = file_id_
    , complete_date = complete_date_
    , is_paused     = is_paused_
    , counts        = counts_
    }
      = "UpdateFileDownload"
        ++ I.cc
        [ "file_id"       `I.p` file_id_
        , "complete_date" `I.p` complete_date_
        , "is_paused"     `I.p` is_paused_
        , "counts"        `I.p` counts_
        ]
  shortShow UpdateFileRemovedFromDownloads
    { file_id = file_id_
    , counts  = counts_
    }
      = "UpdateFileRemovedFromDownloads"
        ++ I.cc
        [ "file_id" `I.p` file_id_
        , "counts"  `I.p` counts_
        ]
  shortShow UpdateApplicationVerificationRequired
    { verification_id      = verification_id_
    , nonce                = nonce_
    , cloud_project_number = cloud_project_number_
    }
      = "UpdateApplicationVerificationRequired"
        ++ I.cc
        [ "verification_id"      `I.p` verification_id_
        , "nonce"                `I.p` nonce_
        , "cloud_project_number" `I.p` cloud_project_number_
        ]
  shortShow UpdateApplicationRecaptchaVerificationRequired
    { verification_id  = verification_id_
    , _action          = _action_
    , recaptcha_key_id = recaptcha_key_id_
    }
      = "UpdateApplicationRecaptchaVerificationRequired"
        ++ I.cc
        [ "verification_id"  `I.p` verification_id_
        , "_action"          `I.p` _action_
        , "recaptcha_key_id" `I.p` recaptcha_key_id_
        ]
  shortShow UpdateCall
    { call = call_
    }
      = "UpdateCall"
        ++ I.cc
        [ "call" `I.p` call_
        ]
  shortShow UpdateGroupCall
    { group_call = group_call_
    }
      = "UpdateGroupCall"
        ++ I.cc
        [ "group_call" `I.p` group_call_
        ]
  shortShow UpdateGroupCallParticipant
    { group_call_id = group_call_id_
    , participant   = participant_
    }
      = "UpdateGroupCallParticipant"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "participant"   `I.p` participant_
        ]
  shortShow UpdateGroupCallParticipants
    { group_call_id        = group_call_id_
    , participant_user_ids = participant_user_ids_
    }
      = "UpdateGroupCallParticipants"
        ++ I.cc
        [ "group_call_id"        `I.p` group_call_id_
        , "participant_user_ids" `I.p` participant_user_ids_
        ]
  shortShow UpdateGroupCallVerificationState
    { group_call_id = group_call_id_
    , generation    = generation_
    , emojis        = emojis_
    }
      = "UpdateGroupCallVerificationState"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "generation"    `I.p` generation_
        , "emojis"        `I.p` emojis_
        ]
  shortShow UpdateNewGroupCallMessage
    { group_call_id = group_call_id_
    , _message      = _message_
    }
      = "UpdateNewGroupCallMessage"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "_message"      `I.p` _message_
        ]
  shortShow UpdateNewGroupCallPaidReaction
    { group_call_id = group_call_id_
    , sender_id     = sender_id_
    , star_count    = star_count_
    }
      = "UpdateNewGroupCallPaidReaction"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "sender_id"     `I.p` sender_id_
        , "star_count"    `I.p` star_count_
        ]
  shortShow UpdateGroupCallMessageSendFailed
    { group_call_id = group_call_id_
    , _message_id   = _message_id_
    , _error        = _error_
    }
      = "UpdateGroupCallMessageSendFailed"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "_message_id"   `I.p` _message_id_
        , "_error"        `I.p` _error_
        ]
  shortShow UpdateGroupCallMessagesDeleted
    { group_call_id = group_call_id_
    , _message_ids  = _message_ids_
    }
      = "UpdateGroupCallMessagesDeleted"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "_message_ids"  `I.p` _message_ids_
        ]
  shortShow UpdateLiveStoryTopDonors
    { group_call_id = group_call_id_
    , donors        = donors_
    }
      = "UpdateLiveStoryTopDonors"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "donors"        `I.p` donors_
        ]
  shortShow UpdateNewCallSignalingData
    { call_id = call_id_
    , _data   = _data_
    }
      = "UpdateNewCallSignalingData"
        ++ I.cc
        [ "call_id" `I.p` call_id_
        , "_data"   `I.p` _data_
        ]
  shortShow UpdateGiftAuctionState
    { state = state_
    }
      = "UpdateGiftAuctionState"
        ++ I.cc
        [ "state" `I.p` state_
        ]
  shortShow UpdateActiveGiftAuctions
    { states = states_
    }
      = "UpdateActiveGiftAuctions"
        ++ I.cc
        [ "states" `I.p` states_
        ]
  shortShow UpdateUserPrivacySettingRules
    { setting = setting_
    , rules   = rules_
    }
      = "UpdateUserPrivacySettingRules"
        ++ I.cc
        [ "setting" `I.p` setting_
        , "rules"   `I.p` rules_
        ]
  shortShow UpdateUnreadMessageCount
    { chat_list            = chat_list_
    , unread_count         = unread_count_
    , unread_unmuted_count = unread_unmuted_count_
    }
      = "UpdateUnreadMessageCount"
        ++ I.cc
        [ "chat_list"            `I.p` chat_list_
        , "unread_count"         `I.p` unread_count_
        , "unread_unmuted_count" `I.p` unread_unmuted_count_
        ]
  shortShow UpdateUnreadChatCount
    { chat_list                      = chat_list_
    , total_count                    = total_count_
    , unread_count                   = unread_count_
    , unread_unmuted_count           = unread_unmuted_count_
    , marked_as_unread_count         = marked_as_unread_count_
    , marked_as_unread_unmuted_count = marked_as_unread_unmuted_count_
    }
      = "UpdateUnreadChatCount"
        ++ I.cc
        [ "chat_list"                      `I.p` chat_list_
        , "total_count"                    `I.p` total_count_
        , "unread_count"                   `I.p` unread_count_
        , "unread_unmuted_count"           `I.p` unread_unmuted_count_
        , "marked_as_unread_count"         `I.p` marked_as_unread_count_
        , "marked_as_unread_unmuted_count" `I.p` marked_as_unread_unmuted_count_
        ]
  shortShow UpdateChatJoinResult
    { query_id = query_id_
    , chat_id  = chat_id_
    , result   = result_
    }
      = "UpdateChatJoinResult"
        ++ I.cc
        [ "query_id" `I.p` query_id_
        , "chat_id"  `I.p` chat_id_
        , "result"   `I.p` result_
        ]
  shortShow UpdateStory
    { story = story_
    }
      = "UpdateStory"
        ++ I.cc
        [ "story" `I.p` story_
        ]
  shortShow UpdateStoryDeleted
    { story_poster_chat_id = story_poster_chat_id_
    , story_id             = story_id_
    }
      = "UpdateStoryDeleted"
        ++ I.cc
        [ "story_poster_chat_id" `I.p` story_poster_chat_id_
        , "story_id"             `I.p` story_id_
        ]
  shortShow UpdateStoryPostSucceeded
    { story        = story_
    , old_story_id = old_story_id_
    }
      = "UpdateStoryPostSucceeded"
        ++ I.cc
        [ "story"        `I.p` story_
        , "old_story_id" `I.p` old_story_id_
        ]
  shortShow UpdateStoryPostFailed
    { story      = story_
    , _error     = _error_
    , error_type = error_type_
    }
      = "UpdateStoryPostFailed"
        ++ I.cc
        [ "story"      `I.p` story_
        , "_error"     `I.p` _error_
        , "error_type" `I.p` error_type_
        ]
  shortShow UpdateChatActiveStories
    { active_stories = active_stories_
    }
      = "UpdateChatActiveStories"
        ++ I.cc
        [ "active_stories" `I.p` active_stories_
        ]
  shortShow UpdateStoryListChatCount
    { story_list = story_list_
    , chat_count = chat_count_
    }
      = "UpdateStoryListChatCount"
        ++ I.cc
        [ "story_list" `I.p` story_list_
        , "chat_count" `I.p` chat_count_
        ]
  shortShow UpdateStoryStealthMode
    { active_until_date   = active_until_date_
    , cooldown_until_date = cooldown_until_date_
    }
      = "UpdateStoryStealthMode"
        ++ I.cc
        [ "active_until_date"   `I.p` active_until_date_
        , "cooldown_until_date" `I.p` cooldown_until_date_
        ]
  shortShow UpdateAllowedBotUsernamePremiumSuffixes
    { suffixes = suffixes_
    }
      = "UpdateAllowedBotUsernamePremiumSuffixes"
        ++ I.cc
        [ "suffixes" `I.p` suffixes_
        ]
  shortShow UpdateTrustedMiniAppBots
    { bot_user_ids = bot_user_ids_
    }
      = "UpdateTrustedMiniAppBots"
        ++ I.cc
        [ "bot_user_ids" `I.p` bot_user_ids_
        ]
  shortShow UpdateOption
    { name  = name_
    , value = value_
    }
      = "UpdateOption"
        ++ I.cc
        [ "name"  `I.p` name_
        , "value" `I.p` value_
        ]
  shortShow UpdateStickerSet
    { sticker_set = sticker_set_
    }
      = "UpdateStickerSet"
        ++ I.cc
        [ "sticker_set" `I.p` sticker_set_
        ]
  shortShow UpdateInstalledStickerSets
    { sticker_type    = sticker_type_
    , sticker_set_ids = sticker_set_ids_
    }
      = "UpdateInstalledStickerSets"
        ++ I.cc
        [ "sticker_type"    `I.p` sticker_type_
        , "sticker_set_ids" `I.p` sticker_set_ids_
        ]
  shortShow UpdateTrendingStickerSets
    { sticker_type = sticker_type_
    , sticker_sets = sticker_sets_
    }
      = "UpdateTrendingStickerSets"
        ++ I.cc
        [ "sticker_type" `I.p` sticker_type_
        , "sticker_sets" `I.p` sticker_sets_
        ]
  shortShow UpdateRecentStickers
    { is_attached = is_attached_
    , sticker_ids = sticker_ids_
    }
      = "UpdateRecentStickers"
        ++ I.cc
        [ "is_attached" `I.p` is_attached_
        , "sticker_ids" `I.p` sticker_ids_
        ]
  shortShow UpdateFavoriteStickers
    { sticker_ids = sticker_ids_
    }
      = "UpdateFavoriteStickers"
        ++ I.cc
        [ "sticker_ids" `I.p` sticker_ids_
        ]
  shortShow UpdateSavedAnimations
    { animation_ids = animation_ids_
    }
      = "UpdateSavedAnimations"
        ++ I.cc
        [ "animation_ids" `I.p` animation_ids_
        ]
  shortShow UpdateSavedNotificationSounds
    { notification_sound_ids = notification_sound_ids_
    }
      = "UpdateSavedNotificationSounds"
        ++ I.cc
        [ "notification_sound_ids" `I.p` notification_sound_ids_
        ]
  shortShow UpdateDefaultBackground
    { for_dark_theme = for_dark_theme_
    , _background    = _background_
    }
      = "UpdateDefaultBackground"
        ++ I.cc
        [ "for_dark_theme" `I.p` for_dark_theme_
        , "_background"    `I.p` _background_
        ]
  shortShow UpdateEmojiChatThemes
    { chat_themes = chat_themes_
    }
      = "UpdateEmojiChatThemes"
        ++ I.cc
        [ "chat_themes" `I.p` chat_themes_
        ]
  shortShow UpdateAccentColors
    { colors                     = colors_
    , available_accent_color_ids = available_accent_color_ids_
    }
      = "UpdateAccentColors"
        ++ I.cc
        [ "colors"                     `I.p` colors_
        , "available_accent_color_ids" `I.p` available_accent_color_ids_
        ]
  shortShow UpdateProfileAccentColors
    { _colors                    = _colors_
    , available_accent_color_ids = available_accent_color_ids_
    }
      = "UpdateProfileAccentColors"
        ++ I.cc
        [ "_colors"                    `I.p` _colors_
        , "available_accent_color_ids" `I.p` available_accent_color_ids_
        ]
  shortShow UpdateWebBrowserSettings
    { settings = settings_
    }
      = "UpdateWebBrowserSettings"
        ++ I.cc
        [ "settings" `I.p` settings_
        ]
  shortShow UpdateLanguagePackStrings
    { localization_target = localization_target_
    , language_pack_id    = language_pack_id_
    , strings             = strings_
    }
      = "UpdateLanguagePackStrings"
        ++ I.cc
        [ "localization_target" `I.p` localization_target_
        , "language_pack_id"    `I.p` language_pack_id_
        , "strings"             `I.p` strings_
        ]
  shortShow UpdateConnectionState
    { _state = _state_
    }
      = "UpdateConnectionState"
        ++ I.cc
        [ "_state" `I.p` _state_
        ]
  shortShow UpdateWebProxyCarrierOpened
    { carrier = carrier_
    }
      = "UpdateWebProxyCarrierOpened"
        ++ I.cc
        [ "carrier" `I.p` carrier_
        ]
  shortShow UpdateWebProxyCarrierData
    { carrier_id = carrier_id_
    , _data      = _data_
    }
      = "UpdateWebProxyCarrierData"
        ++ I.cc
        [ "carrier_id" `I.p` carrier_id_
        , "_data"      `I.p` _data_
        ]
  shortShow UpdateWebProxyCarrierClosed
    { carrier_id = carrier_id_
    }
      = "UpdateWebProxyCarrierClosed"
        ++ I.cc
        [ "carrier_id" `I.p` carrier_id_
        ]
  shortShow UpdateFreezeState
    { is_frozen     = is_frozen_
    , freezing_date = freezing_date_
    , deletion_date = deletion_date_
    , appeal_link   = appeal_link_
    }
      = "UpdateFreezeState"
        ++ I.cc
        [ "is_frozen"     `I.p` is_frozen_
        , "freezing_date" `I.p` freezing_date_
        , "deletion_date" `I.p` deletion_date_
        , "appeal_link"   `I.p` appeal_link_
        ]
  shortShow UpdateAgeVerificationParameters
    { parameters = parameters_
    }
      = "UpdateAgeVerificationParameters"
        ++ I.cc
        [ "parameters" `I.p` parameters_
        ]
  shortShow UpdateTermsOfService
    { terms_of_service_id = terms_of_service_id_
    , terms_of_service    = terms_of_service_
    }
      = "UpdateTermsOfService"
        ++ I.cc
        [ "terms_of_service_id" `I.p` terms_of_service_id_
        , "terms_of_service"    `I.p` terms_of_service_
        ]
  shortShow UpdateUnconfirmedSession
    { session                   = session_
    , unconfirmed_session_count = unconfirmed_session_count_
    }
      = "UpdateUnconfirmedSession"
        ++ I.cc
        [ "session"                   `I.p` session_
        , "unconfirmed_session_count" `I.p` unconfirmed_session_count_
        ]
  shortShow UpdateAttachmentMenuBots
    { bots = bots_
    }
      = "UpdateAttachmentMenuBots"
        ++ I.cc
        [ "bots" `I.p` bots_
        ]
  shortShow UpdateWebAppMessageSent
    { web_app_launch_id = web_app_launch_id_
    }
      = "UpdateWebAppMessageSent"
        ++ I.cc
        [ "web_app_launch_id" `I.p` web_app_launch_id_
        ]
  shortShow UpdateActiveEmojiReactions
    { emojis = emojis_
    }
      = "UpdateActiveEmojiReactions"
        ++ I.cc
        [ "emojis" `I.p` emojis_
        ]
  shortShow UpdateAvailableMessageEffects
    { reaction_effect_ids = reaction_effect_ids_
    , sticker_effect_ids  = sticker_effect_ids_
    }
      = "UpdateAvailableMessageEffects"
        ++ I.cc
        [ "reaction_effect_ids" `I.p` reaction_effect_ids_
        , "sticker_effect_ids"  `I.p` sticker_effect_ids_
        ]
  shortShow UpdateDefaultReactionType
    { reaction_type = reaction_type_
    }
      = "UpdateDefaultReactionType"
        ++ I.cc
        [ "reaction_type" `I.p` reaction_type_
        ]
  shortShow UpdateDefaultPaidReactionType
    { ___type = ___type_
    }
      = "UpdateDefaultPaidReactionType"
        ++ I.cc
        [ "___type" `I.p` ___type_
        ]
  shortShow UpdateSavedMessagesTags
    { saved_messages_topic_id = saved_messages_topic_id_
    , tags                    = tags_
    }
      = "UpdateSavedMessagesTags"
        ++ I.cc
        [ "saved_messages_topic_id" `I.p` saved_messages_topic_id_
        , "tags"                    `I.p` tags_
        ]
  shortShow UpdateActiveLiveLocationMessages
    { __messages = __messages_
    }
      = "UpdateActiveLiveLocationMessages"
        ++ I.cc
        [ "__messages" `I.p` __messages_
        ]
  shortShow UpdateOwnedStarCount
    { star_amount = star_amount_
    }
      = "UpdateOwnedStarCount"
        ++ I.cc
        [ "star_amount" `I.p` star_amount_
        ]
  shortShow UpdateOwnedGramCount
    { gram_amount = gram_amount_
    }
      = "UpdateOwnedGramCount"
        ++ I.cc
        [ "gram_amount" `I.p` gram_amount_
        ]
  shortShow UpdateTonWalletState
    { __state = __state_
    }
      = "UpdateTonWalletState"
        ++ I.cc
        [ "__state" `I.p` __state_
        ]
  shortShow UpdateTonWalletGaslessTransfersInfo
    { _info = _info_
    }
      = "UpdateTonWalletGaslessTransfersInfo"
        ++ I.cc
        [ "_info" `I.p` _info_
        ]
  shortShow UpdateTonWalletTonConnectSession
    { _session = _session_
    }
      = "UpdateTonWalletTonConnectSession"
        ++ I.cc
        [ "_session" `I.p` _session_
        ]
  shortShow UpdateTonWalletTonConnectSessionDisconnectRequired
    { session_ids = session_ids_
    }
      = "UpdateTonWalletTonConnectSessionDisconnectRequired"
        ++ I.cc
        [ "session_ids" `I.p` session_ids_
        ]
  shortShow UpdateChatRevenueAmount
    { chat_id        = chat_id_
    , revenue_amount = revenue_amount_
    }
      = "UpdateChatRevenueAmount"
        ++ I.cc
        [ "chat_id"        `I.p` chat_id_
        , "revenue_amount" `I.p` revenue_amount_
        ]
  shortShow UpdateStarRevenueStatus
    { owner_id = owner_id_
    , _status  = _status_
    }
      = "UpdateStarRevenueStatus"
        ++ I.cc
        [ "owner_id" `I.p` owner_id_
        , "_status"  `I.p` _status_
        ]
  shortShow UpdateGramRevenueStatus
    { __status = __status_
    }
      = "UpdateGramRevenueStatus"
        ++ I.cc
        [ "__status" `I.p` __status_
        ]
  shortShow UpdateSpeechRecognitionTrial
    { max_media_duration = max_media_duration_
    , weekly_count       = weekly_count_
    , left_count         = left_count_
    , next_reset_date    = next_reset_date_
    }
      = "UpdateSpeechRecognitionTrial"
        ++ I.cc
        [ "max_media_duration" `I.p` max_media_duration_
        , "weekly_count"       `I.p` weekly_count_
        , "left_count"         `I.p` left_count_
        , "next_reset_date"    `I.p` next_reset_date_
        ]
  shortShow UpdateSpeechRecognitionInFile
    { recognition_id = recognition_id_
    , partial_text   = partial_text_
    }
      = "UpdateSpeechRecognitionInFile"
        ++ I.cc
        [ "recognition_id" `I.p` recognition_id_
        , "partial_text"   `I.p` partial_text_
        ]
  shortShow UpdateGroupCallMessageLevels
    { levels = levels_
    }
      = "UpdateGroupCallMessageLevels"
        ++ I.cc
        [ "levels" `I.p` levels_
        ]
  shortShow UpdateDiceEmojis
    { emojis = emojis_
    }
      = "UpdateDiceEmojis"
        ++ I.cc
        [ "emojis" `I.p` emojis_
        ]
  shortShow UpdateStakeDiceState
    { ___state = ___state_
    }
      = "UpdateStakeDiceState"
        ++ I.cc
        [ "___state" `I.p` ___state_
        ]
  shortShow UpdateAnimatedEmojiMessageClicked
    { chat_id    = chat_id_
    , message_id = message_id_
    , sticker    = sticker_
    }
      = "UpdateAnimatedEmojiMessageClicked"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        , "sticker"    `I.p` sticker_
        ]
  shortShow UpdateAnimationSearchParameters
    { provider = provider_
    , emojis   = emojis_
    }
      = "UpdateAnimationSearchParameters"
        ++ I.cc
        [ "provider" `I.p` provider_
        , "emojis"   `I.p` emojis_
        ]
  shortShow UpdateTextCompositionStyles
    { styles = styles_
    }
      = "UpdateTextCompositionStyles"
        ++ I.cc
        [ "styles" `I.p` styles_
        ]
  shortShow UpdateSuggestedActions
    { added_actions   = added_actions_
    , removed_actions = removed_actions_
    }
      = "UpdateSuggestedActions"
        ++ I.cc
        [ "added_actions"   `I.p` added_actions_
        , "removed_actions" `I.p` removed_actions_
        ]
  shortShow UpdateSpeedLimitNotification
    { is_upload = is_upload_
    }
      = "UpdateSpeedLimitNotification"
        ++ I.cc
        [ "is_upload" `I.p` is_upload_
        ]
  shortShow UpdateContactCloseBirthdays
    { close_birthday_users = close_birthday_users_
    }
      = "UpdateContactCloseBirthdays"
        ++ I.cc
        [ "close_birthday_users" `I.p` close_birthday_users_
        ]
  shortShow UpdateAutosaveSettings
    { _scope    = _scope_
    , _settings = _settings_
    }
      = "UpdateAutosaveSettings"
        ++ I.cc
        [ "_scope"    `I.p` _scope_
        , "_settings" `I.p` _settings_
        ]
  shortShow UpdateBusinessConnection
    { connection = connection_
    }
      = "UpdateBusinessConnection"
        ++ I.cc
        [ "connection" `I.p` connection_
        ]
  shortShow UpdateNewBusinessMessage
    { connection_id = connection_id_
    , __message     = __message_
    }
      = "UpdateNewBusinessMessage"
        ++ I.cc
        [ "connection_id" `I.p` connection_id_
        , "__message"     `I.p` __message_
        ]
  shortShow UpdateBusinessMessageEdited
    { connection_id = connection_id_
    , __message     = __message_
    }
      = "UpdateBusinessMessageEdited"
        ++ I.cc
        [ "connection_id" `I.p` connection_id_
        , "__message"     `I.p` __message_
        ]
  shortShow UpdateBusinessMessagesDeleted
    { connection_id = connection_id_
    , chat_id       = chat_id_
    , message_ids   = message_ids_
    }
      = "UpdateBusinessMessagesDeleted"
        ++ I.cc
        [ "connection_id" `I.p` connection_id_
        , "chat_id"       `I.p` chat_id_
        , "message_ids"   `I.p` message_ids_
        ]
  shortShow UpdateNewInlineQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , user_location  = user_location_
    , chat_type      = chat_type_
    , query          = query_
    , offset         = offset_
    }
      = "UpdateNewInlineQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "user_location"  `I.p` user_location_
        , "chat_type"      `I.p` chat_type_
        , "query"          `I.p` query_
        , "offset"         `I.p` offset_
        ]
  shortShow UpdateNewChosenInlineResult
    { sender_user_id    = sender_user_id_
    , user_location     = user_location_
    , query             = query_
    , result_id         = result_id_
    , inline_message_id = inline_message_id_
    }
      = "UpdateNewChosenInlineResult"
        ++ I.cc
        [ "sender_user_id"    `I.p` sender_user_id_
        , "user_location"     `I.p` user_location_
        , "query"             `I.p` query_
        , "result_id"         `I.p` result_id_
        , "inline_message_id" `I.p` inline_message_id_
        ]
  shortShow UpdateNewGuestQuery
    { _id                = _id_
    , message            = message_
    , reference_messages = reference_messages_
    }
      = "UpdateNewGuestQuery"
        ++ I.cc
        [ "_id"                `I.p` _id_
        , "message"            `I.p` message_
        , "reference_messages" `I.p` reference_messages_
        ]
  shortShow UpdateNewCallbackQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , chat_id        = chat_id_
    , message_id     = message_id_
    , chat_instance  = chat_instance_
    , payload        = payload_
    }
      = "UpdateNewCallbackQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "chat_id"        `I.p` chat_id_
        , "message_id"     `I.p` message_id_
        , "chat_instance"  `I.p` chat_instance_
        , "payload"        `I.p` payload_
        ]
  shortShow UpdateNewInlineCallbackQuery
    { _id               = _id_
    , sender_user_id    = sender_user_id_
    , inline_message_id = inline_message_id_
    , chat_instance     = chat_instance_
    , payload           = payload_
    }
      = "UpdateNewInlineCallbackQuery"
        ++ I.cc
        [ "_id"               `I.p` _id_
        , "sender_user_id"    `I.p` sender_user_id_
        , "inline_message_id" `I.p` inline_message_id_
        , "chat_instance"     `I.p` chat_instance_
        , "payload"           `I.p` payload_
        ]
  shortShow UpdateNewBusinessCallbackQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , connection_id  = connection_id_
    , __message      = __message_
    , chat_instance  = chat_instance_
    , payload        = payload_
    }
      = "UpdateNewBusinessCallbackQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "connection_id"  `I.p` connection_id_
        , "__message"      `I.p` __message_
        , "chat_instance"  `I.p` chat_instance_
        , "payload"        `I.p` payload_
        ]
  shortShow UpdateNewWidgetQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , chat_id        = chat_id_
    , message_id     = message_id_
    , chat_instance  = chat_instance_
    , _chat_type     = _chat_type_
    , query_type     = query_type_
    , _data          = _data_
    , widget_id      = widget_id_
    , wallet_card    = wallet_card_
    }
      = "UpdateNewWidgetQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "chat_id"        `I.p` chat_id_
        , "message_id"     `I.p` message_id_
        , "chat_instance"  `I.p` chat_instance_
        , "_chat_type"     `I.p` _chat_type_
        , "query_type"     `I.p` query_type_
        , "_data"          `I.p` _data_
        , "widget_id"      `I.p` widget_id_
        , "wallet_card"    `I.p` wallet_card_
        ]
  shortShow UpdateNewInlineWidgetQuery
    { _id               = _id_
    , sender_user_id    = sender_user_id_
    , inline_message_id = inline_message_id_
    , chat_instance     = chat_instance_
    , _chat_type        = _chat_type_
    , query_type        = query_type_
    , _data             = _data_
    , widget_id         = widget_id_
    , wallet_card       = wallet_card_
    }
      = "UpdateNewInlineWidgetQuery"
        ++ I.cc
        [ "_id"               `I.p` _id_
        , "sender_user_id"    `I.p` sender_user_id_
        , "inline_message_id" `I.p` inline_message_id_
        , "chat_instance"     `I.p` chat_instance_
        , "_chat_type"        `I.p` _chat_type_
        , "query_type"        `I.p` query_type_
        , "_data"             `I.p` _data_
        , "widget_id"         `I.p` widget_id_
        , "wallet_card"       `I.p` wallet_card_
        ]
  shortShow UpdateNewWidgetCopyQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , query_type     = query_type_
    , _data          = _data_
    , widget_id      = widget_id_
    , wallet_card    = wallet_card_
    }
      = "UpdateNewWidgetCopyQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "query_type"     `I.p` query_type_
        , "_data"          `I.p` _data_
        , "widget_id"      `I.p` widget_id_
        , "wallet_card"    `I.p` wallet_card_
        ]
  shortShow UpdateNewBotProfileWidgetQuery
    { _id            = _id_
    , sender_user_id = sender_user_id_
    , query_type     = query_type_
    , _data          = _data_
    , wallet_card    = wallet_card_
    }
      = "UpdateNewBotProfileWidgetQuery"
        ++ I.cc
        [ "_id"            `I.p` _id_
        , "sender_user_id" `I.p` sender_user_id_
        , "query_type"     `I.p` query_type_
        , "_data"          `I.p` _data_
        , "wallet_card"    `I.p` wallet_card_
        ]
  shortShow UpdateNewShippingQuery
    { _id              = _id_
    , sender_user_id   = sender_user_id_
    , invoice_payload  = invoice_payload_
    , shipping_address = shipping_address_
    }
      = "UpdateNewShippingQuery"
        ++ I.cc
        [ "_id"              `I.p` _id_
        , "sender_user_id"   `I.p` sender_user_id_
        , "invoice_payload"  `I.p` invoice_payload_
        , "shipping_address" `I.p` shipping_address_
        ]
  shortShow UpdateNewPreCheckoutQuery
    { _id                = _id_
    , sender_user_id     = sender_user_id_
    , currency           = currency_
    , total_amount       = total_amount_
    , _invoice_payload   = _invoice_payload_
    , shipping_option_id = shipping_option_id_
    , order_info         = order_info_
    }
      = "UpdateNewPreCheckoutQuery"
        ++ I.cc
        [ "_id"                `I.p` _id_
        , "sender_user_id"     `I.p` sender_user_id_
        , "currency"           `I.p` currency_
        , "total_amount"       `I.p` total_amount_
        , "_invoice_payload"   `I.p` _invoice_payload_
        , "shipping_option_id" `I.p` shipping_option_id_
        , "order_info"         `I.p` order_info_
        ]
  shortShow UpdateNewCustomEvent
    { event = event_
    }
      = "UpdateNewCustomEvent"
        ++ I.cc
        [ "event" `I.p` event_
        ]
  shortShow UpdateNewCustomQuery
    { _id     = _id_
    , __data  = __data_
    , timeout = timeout_
    }
      = "UpdateNewCustomQuery"
        ++ I.cc
        [ "_id"     `I.p` _id_
        , "__data"  `I.p` __data_
        , "timeout" `I.p` timeout_
        ]
  shortShow UpdateUserSubscription
    { user_id           = user_id_
    , _payload          = _payload_
    , is_canceled       = is_canceled_
    , is_restored       = is_restored_
    , is_payment_failed = is_payment_failed_
    }
      = "UpdateUserSubscription"
        ++ I.cc
        [ "user_id"           `I.p` user_id_
        , "_payload"          `I.p` _payload_
        , "is_canceled"       `I.p` is_canceled_
        , "is_restored"       `I.p` is_restored_
        , "is_payment_failed" `I.p` is_payment_failed_
        ]
  shortShow UpdatePoll
    { poll = poll_
    }
      = "UpdatePoll"
        ++ I.cc
        [ "poll" `I.p` poll_
        ]
  shortShow UpdatePollAnswer
    { poll_id          = poll_id_
    , voter_id         = voter_id_
    , option_ids       = option_ids_
    , option_positions = option_positions_
    }
      = "UpdatePollAnswer"
        ++ I.cc
        [ "poll_id"          `I.p` poll_id_
        , "voter_id"         `I.p` voter_id_
        , "option_ids"       `I.p` option_ids_
        , "option_positions" `I.p` option_positions_
        ]
  shortShow UpdateManagedBot
    { user_id     = user_id_
    , bot_user_id = bot_user_id_
    }
      = "UpdateManagedBot"
        ++ I.cc
        [ "user_id"     `I.p` user_id_
        , "bot_user_id" `I.p` bot_user_id_
        ]
  shortShow UpdateChatMember
    { chat_id                     = chat_id_
    , actor_user_id               = actor_user_id_
    , date                        = date_
    , invite_link                 = invite_link_
    , via_join_request            = via_join_request_
    , via_chat_folder_invite_link = via_chat_folder_invite_link_
    , old_chat_member             = old_chat_member_
    , new_chat_member             = new_chat_member_
    }
      = "UpdateChatMember"
        ++ I.cc
        [ "chat_id"                     `I.p` chat_id_
        , "actor_user_id"               `I.p` actor_user_id_
        , "date"                        `I.p` date_
        , "invite_link"                 `I.p` invite_link_
        , "via_join_request"            `I.p` via_join_request_
        , "via_chat_folder_invite_link" `I.p` via_chat_folder_invite_link_
        , "old_chat_member"             `I.p` old_chat_member_
        , "new_chat_member"             `I.p` new_chat_member_
        ]
  shortShow UpdateNewChatJoinRequest
    { chat_id      = chat_id_
    , request      = request_
    , user_chat_id = user_chat_id_
    , invite_link  = invite_link_
    , query_id     = query_id_
    }
      = "UpdateNewChatJoinRequest"
        ++ I.cc
        [ "chat_id"      `I.p` chat_id_
        , "request"      `I.p` request_
        , "user_chat_id" `I.p` user_chat_id_
        , "invite_link"  `I.p` invite_link_
        , "query_id"     `I.p` query_id_
        ]
  shortShow UpdateChatBoost
    { chat_id = chat_id_
    , boost   = boost_
    }
      = "UpdateChatBoost"
        ++ I.cc
        [ "chat_id" `I.p` chat_id_
        , "boost"   `I.p` boost_
        ]
  shortShow UpdateMessageReaction
    { chat_id            = chat_id_
    , message_id         = message_id_
    , actor_id           = actor_id_
    , date               = date_
    , old_reaction_types = old_reaction_types_
    , new_reaction_types = new_reaction_types_
    }
      = "UpdateMessageReaction"
        ++ I.cc
        [ "chat_id"            `I.p` chat_id_
        , "message_id"         `I.p` message_id_
        , "actor_id"           `I.p` actor_id_
        , "date"               `I.p` date_
        , "old_reaction_types" `I.p` old_reaction_types_
        , "new_reaction_types" `I.p` new_reaction_types_
        ]
  shortShow UpdateMessageReactions
    { chat_id    = chat_id_
    , message_id = message_id_
    , date       = date_
    , reactions  = reactions_
    }
      = "UpdateMessageReactions"
        ++ I.cc
        [ "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        , "date"       `I.p` date_
        , "reactions"  `I.p` reactions_
        ]
  shortShow UpdatePaidMediaPurchased
    { user_id  = user_id_
    , _payload = _payload_
    }
      = "UpdatePaidMediaPurchased"
        ++ I.cc
        [ "user_id"  `I.p` user_id_
        , "_payload" `I.p` _payload_
        ]

instance AT.FromJSON Update where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "updateAuthorizationState"                           -> parseUpdateAuthorizationState v
      "updateNewMessage"                                   -> parseUpdateNewMessage v
      "updateMessageSendAcknowledged"                      -> parseUpdateMessageSendAcknowledged v
      "updateMessageSendSucceeded"                         -> parseUpdateMessageSendSucceeded v
      "updateMessageSendFailed"                            -> parseUpdateMessageSendFailed v
      "updateMessageContent"                               -> parseUpdateMessageContent v
      "updateMessageEphemeralContent"                      -> parseUpdateMessageEphemeralContent v
      "updateMessageEdited"                                -> parseUpdateMessageEdited v
      "updateMessageIsPinned"                              -> parseUpdateMessageIsPinned v
      "updateMessageInteractionInfo"                       -> parseUpdateMessageInteractionInfo v
      "updateMessageContentOpened"                         -> parseUpdateMessageContentOpened v
      "updateMessageMentionRead"                           -> parseUpdateMessageMentionRead v
      "updateMessageUnreadReactions"                       -> parseUpdateMessageUnreadReactions v
      "updateMessageContainsUnreadPollVotes"               -> parseUpdateMessageContainsUnreadPollVotes v
      "updateMessageFactCheck"                             -> parseUpdateMessageFactCheck v
      "updateMessageSuggestedPostInfo"                     -> parseUpdateMessageSuggestedPostInfo v
      "updateMessageLiveLocationViewed"                    -> parseUpdateMessageLiveLocationViewed v
      "updateVideoPublished"                               -> parseUpdateVideoPublished v
      "updateNewChat"                                      -> parseUpdateNewChat v
      "updateChatTitle"                                    -> parseUpdateChatTitle v
      "updateChatPhoto"                                    -> parseUpdateChatPhoto v
      "updateChatAccentColors"                             -> parseUpdateChatAccentColors v
      "updateChatPermissions"                              -> parseUpdateChatPermissions v
      "updateChatLastMessage"                              -> parseUpdateChatLastMessage v
      "updateChatPosition"                                 -> parseUpdateChatPosition v
      "updateChatAddedToList"                              -> parseUpdateChatAddedToList v
      "updateChatRemovedFromList"                          -> parseUpdateChatRemovedFromList v
      "updateChatReadInbox"                                -> parseUpdateChatReadInbox v
      "updateChatReadOutbox"                               -> parseUpdateChatReadOutbox v
      "updateChatActionBar"                                -> parseUpdateChatActionBar v
      "updateChatBusinessBotManageBar"                     -> parseUpdateChatBusinessBotManageBar v
      "updateChatAvailableReactions"                       -> parseUpdateChatAvailableReactions v
      "updateChatDraftMessage"                             -> parseUpdateChatDraftMessage v
      "updateChatTextCompositionParameters"                -> parseUpdateChatTextCompositionParameters v
      "updateChatEmojiStatus"                              -> parseUpdateChatEmojiStatus v
      "updateChatMessageSender"                            -> parseUpdateChatMessageSender v
      "updateChatMessageAutoDeleteTime"                    -> parseUpdateChatMessageAutoDeleteTime v
      "updateChatNotificationSettings"                     -> parseUpdateChatNotificationSettings v
      "updateChatPendingJoinRequests"                      -> parseUpdateChatPendingJoinRequests v
      "updateChatReplyMarkup"                              -> parseUpdateChatReplyMarkup v
      "updateChatBackground"                               -> parseUpdateChatBackground v
      "updateChatTheme"                                    -> parseUpdateChatTheme v
      "updateChatUnreadMentionCount"                       -> parseUpdateChatUnreadMentionCount v
      "updateChatUnreadReactionCount"                      -> parseUpdateChatUnreadReactionCount v
      "updateChatUnreadPollVoteCount"                      -> parseUpdateChatUnreadPollVoteCount v
      "updateChatVideoChat"                                -> parseUpdateChatVideoChat v
      "updateChatDefaultDisableNotification"               -> parseUpdateChatDefaultDisableNotification v
      "updateChatHasProtectedContent"                      -> parseUpdateChatHasProtectedContent v
      "updateChatIsTranslatable"                           -> parseUpdateChatIsTranslatable v
      "updateChatIsMarkedAsUnread"                         -> parseUpdateChatIsMarkedAsUnread v
      "updateChatIsMarkedAsSpam"                           -> parseUpdateChatIsMarkedAsSpam v
      "updateChatViewAsTopics"                             -> parseUpdateChatViewAsTopics v
      "updateChatBlockList"                                -> parseUpdateChatBlockList v
      "updateChatHasScheduledMessages"                     -> parseUpdateChatHasScheduledMessages v
      "updateChatHasWelcomeMessages"                       -> parseUpdateChatHasWelcomeMessages v
      "updateChatFolders"                                  -> parseUpdateChatFolders v
      "updateNewsfeedReadPosition"                         -> parseUpdateNewsfeedReadPosition v
      "updateChatOnlineMemberCount"                        -> parseUpdateChatOnlineMemberCount v
      "updateSavedMessagesTopic"                           -> parseUpdateSavedMessagesTopic v
      "updateSavedMessagesTopicCount"                      -> parseUpdateSavedMessagesTopicCount v
      "updateDirectMessagesChatTopic"                      -> parseUpdateDirectMessagesChatTopic v
      "updateTopicMessageCount"                            -> parseUpdateTopicMessageCount v
      "updateQuickReplyShortcut"                           -> parseUpdateQuickReplyShortcut v
      "updateQuickReplyShortcutDeleted"                    -> parseUpdateQuickReplyShortcutDeleted v
      "updateQuickReplyShortcuts"                          -> parseUpdateQuickReplyShortcuts v
      "updateQuickReplyShortcutMessages"                   -> parseUpdateQuickReplyShortcutMessages v
      "updateChatWelcomeMessages"                          -> parseUpdateChatWelcomeMessages v
      "updateForumTopicInfo"                               -> parseUpdateForumTopicInfo v
      "updateForumTopic"                                   -> parseUpdateForumTopic v
      "updateScopeNotificationSettings"                    -> parseUpdateScopeNotificationSettings v
      "updateReactionNotificationSettings"                 -> parseUpdateReactionNotificationSettings v
      "updateNotification"                                 -> parseUpdateNotification v
      "updateNotificationGroup"                            -> parseUpdateNotificationGroup v
      "updateActiveNotifications"                          -> parseUpdateActiveNotifications v
      "updateHavePendingNotifications"                     -> parseUpdateHavePendingNotifications v
      "updateDeleteMessages"                               -> parseUpdateDeleteMessages v
      "updateChatAction"                                   -> parseUpdateChatAction v
      "updatePendingMessage"                               -> parseUpdatePendingMessage v
      "updateStopMessageDraft"                             -> parseUpdateStopMessageDraft v
      "updateCommunity"                                    -> parseUpdateCommunity v
      "updateUserStatus"                                   -> parseUpdateUserStatus v
      "updateUser"                                         -> parseUpdateUser v
      "updateBasicGroup"                                   -> parseUpdateBasicGroup v
      "updateSupergroup"                                   -> parseUpdateSupergroup v
      "updateSecretChat"                                   -> parseUpdateSecretChat v
      "updateUserFullInfo"                                 -> parseUpdateUserFullInfo v
      "updateBasicGroupFullInfo"                           -> parseUpdateBasicGroupFullInfo v
      "updateSupergroupFullInfo"                           -> parseUpdateSupergroupFullInfo v
      "updateCommunityFullInfo"                            -> parseUpdateCommunityFullInfo v
      "updateServiceNotification"                          -> parseUpdateServiceNotification v
      "updateNewOauthRequest"                              -> parseUpdateNewOauthRequest v
      "updateFile"                                         -> parseUpdateFile v
      "updateFileGenerationStart"                          -> parseUpdateFileGenerationStart v
      "updateFileGenerationStop"                           -> parseUpdateFileGenerationStop v
      "updateFileDownloads"                                -> parseUpdateFileDownloads v
      "updateFileAddedToDownloads"                         -> parseUpdateFileAddedToDownloads v
      "updateFileDownload"                                 -> parseUpdateFileDownload v
      "updateFileRemovedFromDownloads"                     -> parseUpdateFileRemovedFromDownloads v
      "updateApplicationVerificationRequired"              -> parseUpdateApplicationVerificationRequired v
      "updateApplicationRecaptchaVerificationRequired"     -> parseUpdateApplicationRecaptchaVerificationRequired v
      "updateCall"                                         -> parseUpdateCall v
      "updateGroupCall"                                    -> parseUpdateGroupCall v
      "updateGroupCallParticipant"                         -> parseUpdateGroupCallParticipant v
      "updateGroupCallParticipants"                        -> parseUpdateGroupCallParticipants v
      "updateGroupCallVerificationState"                   -> parseUpdateGroupCallVerificationState v
      "updateNewGroupCallMessage"                          -> parseUpdateNewGroupCallMessage v
      "updateNewGroupCallPaidReaction"                     -> parseUpdateNewGroupCallPaidReaction v
      "updateGroupCallMessageSendFailed"                   -> parseUpdateGroupCallMessageSendFailed v
      "updateGroupCallMessagesDeleted"                     -> parseUpdateGroupCallMessagesDeleted v
      "updateLiveStoryTopDonors"                           -> parseUpdateLiveStoryTopDonors v
      "updateNewCallSignalingData"                         -> parseUpdateNewCallSignalingData v
      "updateGiftAuctionState"                             -> parseUpdateGiftAuctionState v
      "updateActiveGiftAuctions"                           -> parseUpdateActiveGiftAuctions v
      "updateUserPrivacySettingRules"                      -> parseUpdateUserPrivacySettingRules v
      "updateUnreadMessageCount"                           -> parseUpdateUnreadMessageCount v
      "updateUnreadChatCount"                              -> parseUpdateUnreadChatCount v
      "updateChatJoinResult"                               -> parseUpdateChatJoinResult v
      "updateStory"                                        -> parseUpdateStory v
      "updateStoryDeleted"                                 -> parseUpdateStoryDeleted v
      "updateStoryPostSucceeded"                           -> parseUpdateStoryPostSucceeded v
      "updateStoryPostFailed"                              -> parseUpdateStoryPostFailed v
      "updateChatActiveStories"                            -> parseUpdateChatActiveStories v
      "updateStoryListChatCount"                           -> parseUpdateStoryListChatCount v
      "updateStoryStealthMode"                             -> parseUpdateStoryStealthMode v
      "updateAllowedBotUsernamePremiumSuffixes"            -> parseUpdateAllowedBotUsernamePremiumSuffixes v
      "updateTrustedMiniAppBots"                           -> parseUpdateTrustedMiniAppBots v
      "updateOption"                                       -> parseUpdateOption v
      "updateStickerSet"                                   -> parseUpdateStickerSet v
      "updateInstalledStickerSets"                         -> parseUpdateInstalledStickerSets v
      "updateTrendingStickerSets"                          -> parseUpdateTrendingStickerSets v
      "updateRecentStickers"                               -> parseUpdateRecentStickers v
      "updateFavoriteStickers"                             -> parseUpdateFavoriteStickers v
      "updateSavedAnimations"                              -> parseUpdateSavedAnimations v
      "updateSavedNotificationSounds"                      -> parseUpdateSavedNotificationSounds v
      "updateDefaultBackground"                            -> parseUpdateDefaultBackground v
      "updateEmojiChatThemes"                              -> parseUpdateEmojiChatThemes v
      "updateAccentColors"                                 -> parseUpdateAccentColors v
      "updateProfileAccentColors"                          -> parseUpdateProfileAccentColors v
      "updateWebBrowserSettings"                           -> parseUpdateWebBrowserSettings v
      "updateLanguagePackStrings"                          -> parseUpdateLanguagePackStrings v
      "updateConnectionState"                              -> parseUpdateConnectionState v
      "updateWebProxyCarrierOpened"                        -> parseUpdateWebProxyCarrierOpened v
      "updateWebProxyCarrierData"                          -> parseUpdateWebProxyCarrierData v
      "updateWebProxyCarrierClosed"                        -> parseUpdateWebProxyCarrierClosed v
      "updateFreezeState"                                  -> parseUpdateFreezeState v
      "updateAgeVerificationParameters"                    -> parseUpdateAgeVerificationParameters v
      "updateTermsOfService"                               -> parseUpdateTermsOfService v
      "updateUnconfirmedSession"                           -> parseUpdateUnconfirmedSession v
      "updateAttachmentMenuBots"                           -> parseUpdateAttachmentMenuBots v
      "updateWebAppMessageSent"                            -> parseUpdateWebAppMessageSent v
      "updateActiveEmojiReactions"                         -> parseUpdateActiveEmojiReactions v
      "updateAvailableMessageEffects"                      -> parseUpdateAvailableMessageEffects v
      "updateDefaultReactionType"                          -> parseUpdateDefaultReactionType v
      "updateDefaultPaidReactionType"                      -> parseUpdateDefaultPaidReactionType v
      "updateSavedMessagesTags"                            -> parseUpdateSavedMessagesTags v
      "updateActiveLiveLocationMessages"                   -> parseUpdateActiveLiveLocationMessages v
      "updateOwnedStarCount"                               -> parseUpdateOwnedStarCount v
      "updateOwnedGramCount"                               -> parseUpdateOwnedGramCount v
      "updateTonWalletState"                               -> parseUpdateTonWalletState v
      "updateTonWalletGaslessTransfersInfo"                -> parseUpdateTonWalletGaslessTransfersInfo v
      "updateTonWalletTonConnectSession"                   -> parseUpdateTonWalletTonConnectSession v
      "updateTonWalletTonConnectSessionDisconnectRequired" -> parseUpdateTonWalletTonConnectSessionDisconnectRequired v
      "updateChatRevenueAmount"                            -> parseUpdateChatRevenueAmount v
      "updateStarRevenueStatus"                            -> parseUpdateStarRevenueStatus v
      "updateGramRevenueStatus"                            -> parseUpdateGramRevenueStatus v
      "updateSpeechRecognitionTrial"                       -> parseUpdateSpeechRecognitionTrial v
      "updateSpeechRecognitionInFile"                      -> parseUpdateSpeechRecognitionInFile v
      "updateGroupCallMessageLevels"                       -> parseUpdateGroupCallMessageLevels v
      "updateDiceEmojis"                                   -> parseUpdateDiceEmojis v
      "updateStakeDiceState"                               -> parseUpdateStakeDiceState v
      "updateAnimatedEmojiMessageClicked"                  -> parseUpdateAnimatedEmojiMessageClicked v
      "updateAnimationSearchParameters"                    -> parseUpdateAnimationSearchParameters v
      "updateTextCompositionStyles"                        -> parseUpdateTextCompositionStyles v
      "updateSuggestedActions"                             -> parseUpdateSuggestedActions v
      "updateSpeedLimitNotification"                       -> parseUpdateSpeedLimitNotification v
      "updateContactCloseBirthdays"                        -> parseUpdateContactCloseBirthdays v
      "updateAutosaveSettings"                             -> parseUpdateAutosaveSettings v
      "updateBusinessConnection"                           -> parseUpdateBusinessConnection v
      "updateNewBusinessMessage"                           -> parseUpdateNewBusinessMessage v
      "updateBusinessMessageEdited"                        -> parseUpdateBusinessMessageEdited v
      "updateBusinessMessagesDeleted"                      -> parseUpdateBusinessMessagesDeleted v
      "updateNewInlineQuery"                               -> parseUpdateNewInlineQuery v
      "updateNewChosenInlineResult"                        -> parseUpdateNewChosenInlineResult v
      "updateNewGuestQuery"                                -> parseUpdateNewGuestQuery v
      "updateNewCallbackQuery"                             -> parseUpdateNewCallbackQuery v
      "updateNewInlineCallbackQuery"                       -> parseUpdateNewInlineCallbackQuery v
      "updateNewBusinessCallbackQuery"                     -> parseUpdateNewBusinessCallbackQuery v
      "updateNewWidgetQuery"                               -> parseUpdateNewWidgetQuery v
      "updateNewInlineWidgetQuery"                         -> parseUpdateNewInlineWidgetQuery v
      "updateNewWidgetCopyQuery"                           -> parseUpdateNewWidgetCopyQuery v
      "updateNewBotProfileWidgetQuery"                     -> parseUpdateNewBotProfileWidgetQuery v
      "updateNewShippingQuery"                             -> parseUpdateNewShippingQuery v
      "updateNewPreCheckoutQuery"                          -> parseUpdateNewPreCheckoutQuery v
      "updateNewCustomEvent"                               -> parseUpdateNewCustomEvent v
      "updateNewCustomQuery"                               -> parseUpdateNewCustomQuery v
      "updateUserSubscription"                             -> parseUpdateUserSubscription v
      "updatePoll"                                         -> parseUpdatePoll v
      "updatePollAnswer"                                   -> parseUpdatePollAnswer v
      "updateManagedBot"                                   -> parseUpdateManagedBot v
      "updateChatMember"                                   -> parseUpdateChatMember v
      "updateNewChatJoinRequest"                           -> parseUpdateNewChatJoinRequest v
      "updateChatBoost"                                    -> parseUpdateChatBoost v
      "updateMessageReaction"                              -> parseUpdateMessageReaction v
      "updateMessageReactions"                             -> parseUpdateMessageReactions v
      "updatePaidMediaPurchased"                           -> parseUpdatePaidMediaPurchased v
      _                                                    -> mempty
    
    where
      parseUpdateAuthorizationState :: A.Value -> AT.Parser Update
      parseUpdateAuthorizationState = A.withObject "UpdateAuthorizationState" $ \o -> do
        authorization_state_ <- o A..:?  "authorization_state"
        pure $ UpdateAuthorizationState
          { authorization_state = authorization_state_
          }
      parseUpdateNewMessage :: A.Value -> AT.Parser Update
      parseUpdateNewMessage = A.withObject "UpdateNewMessage" $ \o -> do
        message_ <- o A..:?  "message"
        pure $ UpdateNewMessage
          { message = message_
          }
      parseUpdateMessageSendAcknowledged :: A.Value -> AT.Parser Update
      parseUpdateMessageSendAcknowledged = A.withObject "UpdateMessageSendAcknowledged" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        pure $ UpdateMessageSendAcknowledged
          { chat_id    = chat_id_
          , message_id = message_id_
          }
      parseUpdateMessageSendSucceeded :: A.Value -> AT.Parser Update
      parseUpdateMessageSendSucceeded = A.withObject "UpdateMessageSendSucceeded" $ \o -> do
        message_        <- o A..:?  "message"
        old_message_id_ <- o A..:?  "old_message_id"
        pure $ UpdateMessageSendSucceeded
          { message        = message_
          , old_message_id = old_message_id_
          }
      parseUpdateMessageSendFailed :: A.Value -> AT.Parser Update
      parseUpdateMessageSendFailed = A.withObject "UpdateMessageSendFailed" $ \o -> do
        message_        <- o A..:?  "message"
        old_message_id_ <- o A..:?  "old_message_id"
        _error_         <- o A..:?  "error"
        pure $ UpdateMessageSendFailed
          { message        = message_
          , old_message_id = old_message_id_
          , _error         = _error_
          }
      parseUpdateMessageContent :: A.Value -> AT.Parser Update
      parseUpdateMessageContent = A.withObject "UpdateMessageContent" $ \o -> do
        chat_id_     <- o A..:?  "chat_id"
        message_id_  <- o A..:?  "message_id"
        new_content_ <- o A..:?  "new_content"
        pure $ UpdateMessageContent
          { chat_id     = chat_id_
          , message_id  = message_id_
          , new_content = new_content_
          }
      parseUpdateMessageEphemeralContent :: A.Value -> AT.Parser Update
      parseUpdateMessageEphemeralContent = A.withObject "UpdateMessageEphemeralContent" $ \o -> do
        chat_id_           <- o A..:?  "chat_id"
        message_id_        <- o A..:?  "message_id"
        ephemeral_content_ <- o A..:?  "ephemeral_content"
        pure $ UpdateMessageEphemeralContent
          { chat_id           = chat_id_
          , message_id        = message_id_
          , ephemeral_content = ephemeral_content_
          }
      parseUpdateMessageEdited :: A.Value -> AT.Parser Update
      parseUpdateMessageEdited = A.withObject "UpdateMessageEdited" $ \o -> do
        chat_id_      <- o A..:?  "chat_id"
        message_id_   <- o A..:?  "message_id"
        edit_date_    <- o A..:?  "edit_date"
        reply_markup_ <- o A..:?  "reply_markup"
        pure $ UpdateMessageEdited
          { chat_id      = chat_id_
          , message_id   = message_id_
          , edit_date    = edit_date_
          , reply_markup = reply_markup_
          }
      parseUpdateMessageIsPinned :: A.Value -> AT.Parser Update
      parseUpdateMessageIsPinned = A.withObject "UpdateMessageIsPinned" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        is_pinned_  <- o A..:?  "is_pinned"
        pure $ UpdateMessageIsPinned
          { chat_id    = chat_id_
          , message_id = message_id_
          , is_pinned  = is_pinned_
          }
      parseUpdateMessageInteractionInfo :: A.Value -> AT.Parser Update
      parseUpdateMessageInteractionInfo = A.withObject "UpdateMessageInteractionInfo" $ \o -> do
        chat_id_          <- o A..:?  "chat_id"
        message_id_       <- o A..:?  "message_id"
        interaction_info_ <- o A..:?  "interaction_info"
        pure $ UpdateMessageInteractionInfo
          { chat_id          = chat_id_
          , message_id       = message_id_
          , interaction_info = interaction_info_
          }
      parseUpdateMessageContentOpened :: A.Value -> AT.Parser Update
      parseUpdateMessageContentOpened = A.withObject "UpdateMessageContentOpened" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        pure $ UpdateMessageContentOpened
          { chat_id    = chat_id_
          , message_id = message_id_
          }
      parseUpdateMessageMentionRead :: A.Value -> AT.Parser Update
      parseUpdateMessageMentionRead = A.withObject "UpdateMessageMentionRead" $ \o -> do
        chat_id_              <- o A..:?  "chat_id"
        message_id_           <- o A..:?  "message_id"
        unread_mention_count_ <- o A..:?  "unread_mention_count"
        pure $ UpdateMessageMentionRead
          { chat_id              = chat_id_
          , message_id           = message_id_
          , unread_mention_count = unread_mention_count_
          }
      parseUpdateMessageUnreadReactions :: A.Value -> AT.Parser Update
      parseUpdateMessageUnreadReactions = A.withObject "UpdateMessageUnreadReactions" $ \o -> do
        chat_id_               <- o A..:?  "chat_id"
        message_id_            <- o A..:?  "message_id"
        unread_reactions_      <- o A..:?  "unread_reactions"
        unread_reaction_count_ <- o A..:?  "unread_reaction_count"
        pure $ UpdateMessageUnreadReactions
          { chat_id               = chat_id_
          , message_id            = message_id_
          , unread_reactions      = unread_reactions_
          , unread_reaction_count = unread_reaction_count_
          }
      parseUpdateMessageContainsUnreadPollVotes :: A.Value -> AT.Parser Update
      parseUpdateMessageContainsUnreadPollVotes = A.withObject "UpdateMessageContainsUnreadPollVotes" $ \o -> do
        chat_id_                    <- o A..:?  "chat_id"
        message_id_                 <- o A..:?  "message_id"
        contains_unread_poll_votes_ <- o A..:?  "contains_unread_poll_votes"
        unread_poll_vote_count_     <- o A..:?  "unread_poll_vote_count"
        pure $ UpdateMessageContainsUnreadPollVotes
          { chat_id                    = chat_id_
          , message_id                 = message_id_
          , contains_unread_poll_votes = contains_unread_poll_votes_
          , unread_poll_vote_count     = unread_poll_vote_count_
          }
      parseUpdateMessageFactCheck :: A.Value -> AT.Parser Update
      parseUpdateMessageFactCheck = A.withObject "UpdateMessageFactCheck" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        fact_check_ <- o A..:?  "fact_check"
        pure $ UpdateMessageFactCheck
          { chat_id    = chat_id_
          , message_id = message_id_
          , fact_check = fact_check_
          }
      parseUpdateMessageSuggestedPostInfo :: A.Value -> AT.Parser Update
      parseUpdateMessageSuggestedPostInfo = A.withObject "UpdateMessageSuggestedPostInfo" $ \o -> do
        chat_id_             <- o A..:?  "chat_id"
        message_id_          <- o A..:?  "message_id"
        suggested_post_info_ <- o A..:?  "suggested_post_info"
        pure $ UpdateMessageSuggestedPostInfo
          { chat_id             = chat_id_
          , message_id          = message_id_
          , suggested_post_info = suggested_post_info_
          }
      parseUpdateMessageLiveLocationViewed :: A.Value -> AT.Parser Update
      parseUpdateMessageLiveLocationViewed = A.withObject "UpdateMessageLiveLocationViewed" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        pure $ UpdateMessageLiveLocationViewed
          { chat_id    = chat_id_
          , message_id = message_id_
          }
      parseUpdateVideoPublished :: A.Value -> AT.Parser Update
      parseUpdateVideoPublished = A.withObject "UpdateVideoPublished" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        pure $ UpdateVideoPublished
          { chat_id    = chat_id_
          , message_id = message_id_
          }
      parseUpdateNewChat :: A.Value -> AT.Parser Update
      parseUpdateNewChat = A.withObject "UpdateNewChat" $ \o -> do
        chat_ <- o A..:?  "chat"
        pure $ UpdateNewChat
          { chat = chat_
          }
      parseUpdateChatTitle :: A.Value -> AT.Parser Update
      parseUpdateChatTitle = A.withObject "UpdateChatTitle" $ \o -> do
        chat_id_ <- o A..:?  "chat_id"
        title_   <- o A..:?  "title"
        pure $ UpdateChatTitle
          { chat_id = chat_id_
          , title   = title_
          }
      parseUpdateChatPhoto :: A.Value -> AT.Parser Update
      parseUpdateChatPhoto = A.withObject "UpdateChatPhoto" $ \o -> do
        chat_id_ <- o A..:?  "chat_id"
        photo_   <- o A..:?  "photo"
        pure $ UpdateChatPhoto
          { chat_id = chat_id_
          , photo   = photo_
          }
      parseUpdateChatAccentColors :: A.Value -> AT.Parser Update
      parseUpdateChatAccentColors = A.withObject "UpdateChatAccentColors" $ \o -> do
        chat_id_                            <- o A..:?                       "chat_id"
        accent_color_id_                    <- o A..:?                       "accent_color_id"
        background_custom_emoji_id_         <- fmap I.readInt64 <$> o A..:?  "background_custom_emoji_id"
        upgraded_gift_colors_               <- o A..:?                       "upgraded_gift_colors"
        profile_accent_color_id_            <- o A..:?                       "profile_accent_color_id"
        profile_background_custom_emoji_id_ <- fmap I.readInt64 <$> o A..:?  "profile_background_custom_emoji_id"
        pure $ UpdateChatAccentColors
          { chat_id                            = chat_id_
          , accent_color_id                    = accent_color_id_
          , background_custom_emoji_id         = background_custom_emoji_id_
          , upgraded_gift_colors               = upgraded_gift_colors_
          , profile_accent_color_id            = profile_accent_color_id_
          , profile_background_custom_emoji_id = profile_background_custom_emoji_id_
          }
      parseUpdateChatPermissions :: A.Value -> AT.Parser Update
      parseUpdateChatPermissions = A.withObject "UpdateChatPermissions" $ \o -> do
        chat_id_     <- o A..:?  "chat_id"
        permissions_ <- o A..:?  "permissions"
        pure $ UpdateChatPermissions
          { chat_id     = chat_id_
          , permissions = permissions_
          }
      parseUpdateChatLastMessage :: A.Value -> AT.Parser Update
      parseUpdateChatLastMessage = A.withObject "UpdateChatLastMessage" $ \o -> do
        chat_id_      <- o A..:?  "chat_id"
        last_message_ <- o A..:?  "last_message"
        positions_    <- o A..:?  "positions"
        pure $ UpdateChatLastMessage
          { chat_id      = chat_id_
          , last_message = last_message_
          , positions    = positions_
          }
      parseUpdateChatPosition :: A.Value -> AT.Parser Update
      parseUpdateChatPosition = A.withObject "UpdateChatPosition" $ \o -> do
        chat_id_  <- o A..:?  "chat_id"
        position_ <- o A..:?  "position"
        pure $ UpdateChatPosition
          { chat_id  = chat_id_
          , position = position_
          }
      parseUpdateChatAddedToList :: A.Value -> AT.Parser Update
      parseUpdateChatAddedToList = A.withObject "UpdateChatAddedToList" $ \o -> do
        chat_id_   <- o A..:?  "chat_id"
        chat_list_ <- o A..:?  "chat_list"
        pure $ UpdateChatAddedToList
          { chat_id   = chat_id_
          , chat_list = chat_list_
          }
      parseUpdateChatRemovedFromList :: A.Value -> AT.Parser Update
      parseUpdateChatRemovedFromList = A.withObject "UpdateChatRemovedFromList" $ \o -> do
        chat_id_   <- o A..:?  "chat_id"
        chat_list_ <- o A..:?  "chat_list"
        pure $ UpdateChatRemovedFromList
          { chat_id   = chat_id_
          , chat_list = chat_list_
          }
      parseUpdateChatReadInbox :: A.Value -> AT.Parser Update
      parseUpdateChatReadInbox = A.withObject "UpdateChatReadInbox" $ \o -> do
        chat_id_                    <- o A..:?  "chat_id"
        last_read_inbox_message_id_ <- o A..:?  "last_read_inbox_message_id"
        unread_count_               <- o A..:?  "unread_count"
        pure $ UpdateChatReadInbox
          { chat_id                    = chat_id_
          , last_read_inbox_message_id = last_read_inbox_message_id_
          , unread_count               = unread_count_
          }
      parseUpdateChatReadOutbox :: A.Value -> AT.Parser Update
      parseUpdateChatReadOutbox = A.withObject "UpdateChatReadOutbox" $ \o -> do
        chat_id_                     <- o A..:?  "chat_id"
        last_read_outbox_message_id_ <- o A..:?  "last_read_outbox_message_id"
        pure $ UpdateChatReadOutbox
          { chat_id                     = chat_id_
          , last_read_outbox_message_id = last_read_outbox_message_id_
          }
      parseUpdateChatActionBar :: A.Value -> AT.Parser Update
      parseUpdateChatActionBar = A.withObject "UpdateChatActionBar" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        action_bar_ <- o A..:?  "action_bar"
        pure $ UpdateChatActionBar
          { chat_id    = chat_id_
          , action_bar = action_bar_
          }
      parseUpdateChatBusinessBotManageBar :: A.Value -> AT.Parser Update
      parseUpdateChatBusinessBotManageBar = A.withObject "UpdateChatBusinessBotManageBar" $ \o -> do
        chat_id_                 <- o A..:?  "chat_id"
        business_bot_manage_bar_ <- o A..:?  "business_bot_manage_bar"
        pure $ UpdateChatBusinessBotManageBar
          { chat_id                 = chat_id_
          , business_bot_manage_bar = business_bot_manage_bar_
          }
      parseUpdateChatAvailableReactions :: A.Value -> AT.Parser Update
      parseUpdateChatAvailableReactions = A.withObject "UpdateChatAvailableReactions" $ \o -> do
        chat_id_             <- o A..:?  "chat_id"
        available_reactions_ <- o A..:?  "available_reactions"
        pure $ UpdateChatAvailableReactions
          { chat_id             = chat_id_
          , available_reactions = available_reactions_
          }
      parseUpdateChatDraftMessage :: A.Value -> AT.Parser Update
      parseUpdateChatDraftMessage = A.withObject "UpdateChatDraftMessage" $ \o -> do
        chat_id_       <- o A..:?  "chat_id"
        draft_message_ <- o A..:?  "draft_message"
        positions_     <- o A..:?  "positions"
        pure $ UpdateChatDraftMessage
          { chat_id       = chat_id_
          , draft_message = draft_message_
          , positions     = positions_
          }
      parseUpdateChatTextCompositionParameters :: A.Value -> AT.Parser Update
      parseUpdateChatTextCompositionParameters = A.withObject "UpdateChatTextCompositionParameters" $ \o -> do
        chat_id_                     <- o A..:?  "chat_id"
        text_composition_parameters_ <- o A..:?  "text_composition_parameters"
        pure $ UpdateChatTextCompositionParameters
          { chat_id                     = chat_id_
          , text_composition_parameters = text_composition_parameters_
          }
      parseUpdateChatEmojiStatus :: A.Value -> AT.Parser Update
      parseUpdateChatEmojiStatus = A.withObject "UpdateChatEmojiStatus" $ \o -> do
        chat_id_      <- o A..:?  "chat_id"
        emoji_status_ <- o A..:?  "emoji_status"
        pure $ UpdateChatEmojiStatus
          { chat_id      = chat_id_
          , emoji_status = emoji_status_
          }
      parseUpdateChatMessageSender :: A.Value -> AT.Parser Update
      parseUpdateChatMessageSender = A.withObject "UpdateChatMessageSender" $ \o -> do
        chat_id_           <- o A..:?  "chat_id"
        message_sender_id_ <- o A..:?  "message_sender_id"
        pure $ UpdateChatMessageSender
          { chat_id           = chat_id_
          , message_sender_id = message_sender_id_
          }
      parseUpdateChatMessageAutoDeleteTime :: A.Value -> AT.Parser Update
      parseUpdateChatMessageAutoDeleteTime = A.withObject "UpdateChatMessageAutoDeleteTime" $ \o -> do
        chat_id_                  <- o A..:?  "chat_id"
        message_auto_delete_time_ <- o A..:?  "message_auto_delete_time"
        pure $ UpdateChatMessageAutoDeleteTime
          { chat_id                  = chat_id_
          , message_auto_delete_time = message_auto_delete_time_
          }
      parseUpdateChatNotificationSettings :: A.Value -> AT.Parser Update
      parseUpdateChatNotificationSettings = A.withObject "UpdateChatNotificationSettings" $ \o -> do
        chat_id_               <- o A..:?  "chat_id"
        notification_settings_ <- o A..:?  "notification_settings"
        pure $ UpdateChatNotificationSettings
          { chat_id               = chat_id_
          , notification_settings = notification_settings_
          }
      parseUpdateChatPendingJoinRequests :: A.Value -> AT.Parser Update
      parseUpdateChatPendingJoinRequests = A.withObject "UpdateChatPendingJoinRequests" $ \o -> do
        chat_id_               <- o A..:?  "chat_id"
        pending_join_requests_ <- o A..:?  "pending_join_requests"
        pure $ UpdateChatPendingJoinRequests
          { chat_id               = chat_id_
          , pending_join_requests = pending_join_requests_
          }
      parseUpdateChatReplyMarkup :: A.Value -> AT.Parser Update
      parseUpdateChatReplyMarkup = A.withObject "UpdateChatReplyMarkup" $ \o -> do
        chat_id_              <- o A..:?  "chat_id"
        reply_markup_message_ <- o A..:?  "reply_markup_message"
        pure $ UpdateChatReplyMarkup
          { chat_id              = chat_id_
          , reply_markup_message = reply_markup_message_
          }
      parseUpdateChatBackground :: A.Value -> AT.Parser Update
      parseUpdateChatBackground = A.withObject "UpdateChatBackground" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        background_ <- o A..:?  "background"
        pure $ UpdateChatBackground
          { chat_id    = chat_id_
          , background = background_
          }
      parseUpdateChatTheme :: A.Value -> AT.Parser Update
      parseUpdateChatTheme = A.withObject "UpdateChatTheme" $ \o -> do
        chat_id_ <- o A..:?  "chat_id"
        theme_   <- o A..:?  "theme"
        pure $ UpdateChatTheme
          { chat_id = chat_id_
          , theme   = theme_
          }
      parseUpdateChatUnreadMentionCount :: A.Value -> AT.Parser Update
      parseUpdateChatUnreadMentionCount = A.withObject "UpdateChatUnreadMentionCount" $ \o -> do
        chat_id_              <- o A..:?  "chat_id"
        unread_mention_count_ <- o A..:?  "unread_mention_count"
        pure $ UpdateChatUnreadMentionCount
          { chat_id              = chat_id_
          , unread_mention_count = unread_mention_count_
          }
      parseUpdateChatUnreadReactionCount :: A.Value -> AT.Parser Update
      parseUpdateChatUnreadReactionCount = A.withObject "UpdateChatUnreadReactionCount" $ \o -> do
        chat_id_               <- o A..:?  "chat_id"
        unread_reaction_count_ <- o A..:?  "unread_reaction_count"
        pure $ UpdateChatUnreadReactionCount
          { chat_id               = chat_id_
          , unread_reaction_count = unread_reaction_count_
          }
      parseUpdateChatUnreadPollVoteCount :: A.Value -> AT.Parser Update
      parseUpdateChatUnreadPollVoteCount = A.withObject "UpdateChatUnreadPollVoteCount" $ \o -> do
        chat_id_                <- o A..:?  "chat_id"
        unread_poll_vote_count_ <- o A..:?  "unread_poll_vote_count"
        pure $ UpdateChatUnreadPollVoteCount
          { chat_id                = chat_id_
          , unread_poll_vote_count = unread_poll_vote_count_
          }
      parseUpdateChatVideoChat :: A.Value -> AT.Parser Update
      parseUpdateChatVideoChat = A.withObject "UpdateChatVideoChat" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        video_chat_ <- o A..:?  "video_chat"
        pure $ UpdateChatVideoChat
          { chat_id    = chat_id_
          , video_chat = video_chat_
          }
      parseUpdateChatDefaultDisableNotification :: A.Value -> AT.Parser Update
      parseUpdateChatDefaultDisableNotification = A.withObject "UpdateChatDefaultDisableNotification" $ \o -> do
        chat_id_                      <- o A..:?  "chat_id"
        default_disable_notification_ <- o A..:?  "default_disable_notification"
        pure $ UpdateChatDefaultDisableNotification
          { chat_id                      = chat_id_
          , default_disable_notification = default_disable_notification_
          }
      parseUpdateChatHasProtectedContent :: A.Value -> AT.Parser Update
      parseUpdateChatHasProtectedContent = A.withObject "UpdateChatHasProtectedContent" $ \o -> do
        chat_id_               <- o A..:?  "chat_id"
        has_protected_content_ <- o A..:?  "has_protected_content"
        pure $ UpdateChatHasProtectedContent
          { chat_id               = chat_id_
          , has_protected_content = has_protected_content_
          }
      parseUpdateChatIsTranslatable :: A.Value -> AT.Parser Update
      parseUpdateChatIsTranslatable = A.withObject "UpdateChatIsTranslatable" $ \o -> do
        chat_id_         <- o A..:?  "chat_id"
        is_translatable_ <- o A..:?  "is_translatable"
        pure $ UpdateChatIsTranslatable
          { chat_id         = chat_id_
          , is_translatable = is_translatable_
          }
      parseUpdateChatIsMarkedAsUnread :: A.Value -> AT.Parser Update
      parseUpdateChatIsMarkedAsUnread = A.withObject "UpdateChatIsMarkedAsUnread" $ \o -> do
        chat_id_             <- o A..:?  "chat_id"
        is_marked_as_unread_ <- o A..:?  "is_marked_as_unread"
        pure $ UpdateChatIsMarkedAsUnread
          { chat_id             = chat_id_
          , is_marked_as_unread = is_marked_as_unread_
          }
      parseUpdateChatIsMarkedAsSpam :: A.Value -> AT.Parser Update
      parseUpdateChatIsMarkedAsSpam = A.withObject "UpdateChatIsMarkedAsSpam" $ \o -> do
        chat_id_           <- o A..:?  "chat_id"
        is_marked_as_spam_ <- o A..:?  "is_marked_as_spam"
        pure $ UpdateChatIsMarkedAsSpam
          { chat_id           = chat_id_
          , is_marked_as_spam = is_marked_as_spam_
          }
      parseUpdateChatViewAsTopics :: A.Value -> AT.Parser Update
      parseUpdateChatViewAsTopics = A.withObject "UpdateChatViewAsTopics" $ \o -> do
        chat_id_        <- o A..:?  "chat_id"
        view_as_topics_ <- o A..:?  "view_as_topics"
        pure $ UpdateChatViewAsTopics
          { chat_id        = chat_id_
          , view_as_topics = view_as_topics_
          }
      parseUpdateChatBlockList :: A.Value -> AT.Parser Update
      parseUpdateChatBlockList = A.withObject "UpdateChatBlockList" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        block_list_ <- o A..:?  "block_list"
        pure $ UpdateChatBlockList
          { chat_id    = chat_id_
          , block_list = block_list_
          }
      parseUpdateChatHasScheduledMessages :: A.Value -> AT.Parser Update
      parseUpdateChatHasScheduledMessages = A.withObject "UpdateChatHasScheduledMessages" $ \o -> do
        chat_id_                <- o A..:?  "chat_id"
        has_scheduled_messages_ <- o A..:?  "has_scheduled_messages"
        pure $ UpdateChatHasScheduledMessages
          { chat_id                = chat_id_
          , has_scheduled_messages = has_scheduled_messages_
          }
      parseUpdateChatHasWelcomeMessages :: A.Value -> AT.Parser Update
      parseUpdateChatHasWelcomeMessages = A.withObject "UpdateChatHasWelcomeMessages" $ \o -> do
        chat_id_              <- o A..:?  "chat_id"
        has_welcome_messages_ <- o A..:?  "has_welcome_messages"
        pure $ UpdateChatHasWelcomeMessages
          { chat_id              = chat_id_
          , has_welcome_messages = has_welcome_messages_
          }
      parseUpdateChatFolders :: A.Value -> AT.Parser Update
      parseUpdateChatFolders = A.withObject "UpdateChatFolders" $ \o -> do
        chat_folders_            <- o A..:?  "chat_folders"
        main_chat_list_position_ <- o A..:?  "main_chat_list_position"
        are_tags_enabled_        <- o A..:?  "are_tags_enabled"
        pure $ UpdateChatFolders
          { chat_folders            = chat_folders_
          , main_chat_list_position = main_chat_list_position_
          , are_tags_enabled        = are_tags_enabled_
          }
      parseUpdateNewsfeedReadPosition :: A.Value -> AT.Parser Update
      parseUpdateNewsfeedReadPosition = A.withObject "UpdateNewsfeedReadPosition" $ \o -> do
        chat_folder_id_ <- o A..:?  "chat_folder_id"
        read_position_  <- o A..:?  "read_position"
        pure $ UpdateNewsfeedReadPosition
          { chat_folder_id = chat_folder_id_
          , read_position  = read_position_
          }
      parseUpdateChatOnlineMemberCount :: A.Value -> AT.Parser Update
      parseUpdateChatOnlineMemberCount = A.withObject "UpdateChatOnlineMemberCount" $ \o -> do
        chat_id_             <- o A..:?  "chat_id"
        online_member_count_ <- o A..:?  "online_member_count"
        pure $ UpdateChatOnlineMemberCount
          { chat_id             = chat_id_
          , online_member_count = online_member_count_
          }
      parseUpdateSavedMessagesTopic :: A.Value -> AT.Parser Update
      parseUpdateSavedMessagesTopic = A.withObject "UpdateSavedMessagesTopic" $ \o -> do
        topic_ <- o A..:?  "topic"
        pure $ UpdateSavedMessagesTopic
          { topic = topic_
          }
      parseUpdateSavedMessagesTopicCount :: A.Value -> AT.Parser Update
      parseUpdateSavedMessagesTopicCount = A.withObject "UpdateSavedMessagesTopicCount" $ \o -> do
        topic_count_ <- o A..:?  "topic_count"
        pure $ UpdateSavedMessagesTopicCount
          { topic_count = topic_count_
          }
      parseUpdateDirectMessagesChatTopic :: A.Value -> AT.Parser Update
      parseUpdateDirectMessagesChatTopic = A.withObject "UpdateDirectMessagesChatTopic" $ \o -> do
        _topic_ <- o A..:?  "topic"
        pure $ UpdateDirectMessagesChatTopic
          { _topic = _topic_
          }
      parseUpdateTopicMessageCount :: A.Value -> AT.Parser Update
      parseUpdateTopicMessageCount = A.withObject "UpdateTopicMessageCount" $ \o -> do
        chat_id_       <- o A..:?  "chat_id"
        topic_id_      <- o A..:?  "topic_id"
        message_count_ <- o A..:?  "message_count"
        pure $ UpdateTopicMessageCount
          { chat_id       = chat_id_
          , topic_id      = topic_id_
          , message_count = message_count_
          }
      parseUpdateQuickReplyShortcut :: A.Value -> AT.Parser Update
      parseUpdateQuickReplyShortcut = A.withObject "UpdateQuickReplyShortcut" $ \o -> do
        shortcut_ <- o A..:?  "shortcut"
        pure $ UpdateQuickReplyShortcut
          { shortcut = shortcut_
          }
      parseUpdateQuickReplyShortcutDeleted :: A.Value -> AT.Parser Update
      parseUpdateQuickReplyShortcutDeleted = A.withObject "UpdateQuickReplyShortcutDeleted" $ \o -> do
        shortcut_id_ <- o A..:?  "shortcut_id"
        pure $ UpdateQuickReplyShortcutDeleted
          { shortcut_id = shortcut_id_
          }
      parseUpdateQuickReplyShortcuts :: A.Value -> AT.Parser Update
      parseUpdateQuickReplyShortcuts = A.withObject "UpdateQuickReplyShortcuts" $ \o -> do
        shortcut_ids_ <- o A..:?  "shortcut_ids"
        pure $ UpdateQuickReplyShortcuts
          { shortcut_ids = shortcut_ids_
          }
      parseUpdateQuickReplyShortcutMessages :: A.Value -> AT.Parser Update
      parseUpdateQuickReplyShortcutMessages = A.withObject "UpdateQuickReplyShortcutMessages" $ \o -> do
        shortcut_id_ <- o A..:?  "shortcut_id"
        messages_    <- o A..:?  "messages"
        pure $ UpdateQuickReplyShortcutMessages
          { shortcut_id = shortcut_id_
          , messages    = messages_
          }
      parseUpdateChatWelcomeMessages :: A.Value -> AT.Parser Update
      parseUpdateChatWelcomeMessages = A.withObject "UpdateChatWelcomeMessages" $ \o -> do
        chat_id_   <- o A..:?  "chat_id"
        _messages_ <- o A..:?  "messages"
        pure $ UpdateChatWelcomeMessages
          { chat_id   = chat_id_
          , _messages = _messages_
          }
      parseUpdateForumTopicInfo :: A.Value -> AT.Parser Update
      parseUpdateForumTopicInfo = A.withObject "UpdateForumTopicInfo" $ \o -> do
        info_ <- o A..:?  "info"
        pure $ UpdateForumTopicInfo
          { info = info_
          }
      parseUpdateForumTopic :: A.Value -> AT.Parser Update
      parseUpdateForumTopic = A.withObject "UpdateForumTopic" $ \o -> do
        chat_id_                     <- o A..:?  "chat_id"
        forum_topic_id_              <- o A..:?  "forum_topic_id"
        is_pinned_                   <- o A..:?  "is_pinned"
        last_read_inbox_message_id_  <- o A..:?  "last_read_inbox_message_id"
        last_read_outbox_message_id_ <- o A..:?  "last_read_outbox_message_id"
        unread_mention_count_        <- o A..:?  "unread_mention_count"
        unread_reaction_count_       <- o A..:?  "unread_reaction_count"
        unread_poll_vote_count_      <- o A..:?  "unread_poll_vote_count"
        notification_settings_       <- o A..:?  "notification_settings"
        draft_message_               <- o A..:?  "draft_message"
        pure $ UpdateForumTopic
          { chat_id                     = chat_id_
          , forum_topic_id              = forum_topic_id_
          , is_pinned                   = is_pinned_
          , last_read_inbox_message_id  = last_read_inbox_message_id_
          , last_read_outbox_message_id = last_read_outbox_message_id_
          , unread_mention_count        = unread_mention_count_
          , unread_reaction_count       = unread_reaction_count_
          , unread_poll_vote_count      = unread_poll_vote_count_
          , notification_settings       = notification_settings_
          , draft_message               = draft_message_
          }
      parseUpdateScopeNotificationSettings :: A.Value -> AT.Parser Update
      parseUpdateScopeNotificationSettings = A.withObject "UpdateScopeNotificationSettings" $ \o -> do
        scope_                  <- o A..:?  "scope"
        _notification_settings_ <- o A..:?  "notification_settings"
        pure $ UpdateScopeNotificationSettings
          { scope                  = scope_
          , _notification_settings = _notification_settings_
          }
      parseUpdateReactionNotificationSettings :: A.Value -> AT.Parser Update
      parseUpdateReactionNotificationSettings = A.withObject "UpdateReactionNotificationSettings" $ \o -> do
        __notification_settings_ <- o A..:?  "notification_settings"
        pure $ UpdateReactionNotificationSettings
          { __notification_settings = __notification_settings_
          }
      parseUpdateNotification :: A.Value -> AT.Parser Update
      parseUpdateNotification = A.withObject "UpdateNotification" $ \o -> do
        notification_group_id_ <- o A..:?  "notification_group_id"
        notification_          <- o A..:?  "notification"
        pure $ UpdateNotification
          { notification_group_id = notification_group_id_
          , notification          = notification_
          }
      parseUpdateNotificationGroup :: A.Value -> AT.Parser Update
      parseUpdateNotificationGroup = A.withObject "UpdateNotificationGroup" $ \o -> do
        notification_group_id_         <- o A..:?                       "notification_group_id"
        _type_                         <- o A..:?                       "type"
        chat_id_                       <- o A..:?                       "chat_id"
        notification_settings_chat_id_ <- o A..:?                       "notification_settings_chat_id"
        notification_sound_id_         <- fmap I.readInt64 <$> o A..:?  "notification_sound_id"
        total_count_                   <- o A..:?                       "total_count"
        added_notifications_           <- o A..:?                       "added_notifications"
        removed_notification_ids_      <- o A..:?                       "removed_notification_ids"
        pure $ UpdateNotificationGroup
          { notification_group_id         = notification_group_id_
          , _type                         = _type_
          , chat_id                       = chat_id_
          , notification_settings_chat_id = notification_settings_chat_id_
          , notification_sound_id         = notification_sound_id_
          , total_count                   = total_count_
          , added_notifications           = added_notifications_
          , removed_notification_ids      = removed_notification_ids_
          }
      parseUpdateActiveNotifications :: A.Value -> AT.Parser Update
      parseUpdateActiveNotifications = A.withObject "UpdateActiveNotifications" $ \o -> do
        groups_ <- o A..:?  "groups"
        pure $ UpdateActiveNotifications
          { groups = groups_
          }
      parseUpdateHavePendingNotifications :: A.Value -> AT.Parser Update
      parseUpdateHavePendingNotifications = A.withObject "UpdateHavePendingNotifications" $ \o -> do
        have_delayed_notifications_    <- o A..:?  "have_delayed_notifications"
        have_unreceived_notifications_ <- o A..:?  "have_unreceived_notifications"
        pure $ UpdateHavePendingNotifications
          { have_delayed_notifications    = have_delayed_notifications_
          , have_unreceived_notifications = have_unreceived_notifications_
          }
      parseUpdateDeleteMessages :: A.Value -> AT.Parser Update
      parseUpdateDeleteMessages = A.withObject "UpdateDeleteMessages" $ \o -> do
        chat_id_      <- o A..:?  "chat_id"
        message_ids_  <- o A..:?  "message_ids"
        is_permanent_ <- o A..:?  "is_permanent"
        from_cache_   <- o A..:?  "from_cache"
        pure $ UpdateDeleteMessages
          { chat_id      = chat_id_
          , message_ids  = message_ids_
          , is_permanent = is_permanent_
          , from_cache   = from_cache_
          }
      parseUpdateChatAction :: A.Value -> AT.Parser Update
      parseUpdateChatAction = A.withObject "UpdateChatAction" $ \o -> do
        chat_id_   <- o A..:?  "chat_id"
        topic_id_  <- o A..:?  "topic_id"
        sender_id_ <- o A..:?  "sender_id"
        action_    <- o A..:?  "action"
        pure $ UpdateChatAction
          { chat_id   = chat_id_
          , topic_id  = topic_id_
          , sender_id = sender_id_
          , action    = action_
          }
      parseUpdatePendingMessage :: A.Value -> AT.Parser Update
      parseUpdatePendingMessage = A.withObject "UpdatePendingMessage" $ \o -> do
        chat_id_        <- o A..:?                       "chat_id"
        forum_topic_id_ <- o A..:?                       "forum_topic_id"
        draft_id_       <- fmap I.readInt64 <$> o A..:?  "draft_id"
        can_stop_       <- o A..:?                       "can_stop"
        keep_on_stop_   <- o A..:?                       "keep_on_stop"
        content_        <- o A..:?                       "content"
        pure $ UpdatePendingMessage
          { chat_id        = chat_id_
          , forum_topic_id = forum_topic_id_
          , draft_id       = draft_id_
          , can_stop       = can_stop_
          , keep_on_stop   = keep_on_stop_
          , content        = content_
          }
      parseUpdateStopMessageDraft :: A.Value -> AT.Parser Update
      parseUpdateStopMessageDraft = A.withObject "UpdateStopMessageDraft" $ \o -> do
        chat_id_        <- o A..:?                       "chat_id"
        forum_topic_id_ <- o A..:?                       "forum_topic_id"
        draft_id_       <- fmap I.readInt64 <$> o A..:?  "draft_id"
        pure $ UpdateStopMessageDraft
          { chat_id        = chat_id_
          , forum_topic_id = forum_topic_id_
          , draft_id       = draft_id_
          }
      parseUpdateCommunity :: A.Value -> AT.Parser Update
      parseUpdateCommunity = A.withObject "UpdateCommunity" $ \o -> do
        community_ <- o A..:?  "community"
        pure $ UpdateCommunity
          { community = community_
          }
      parseUpdateUserStatus :: A.Value -> AT.Parser Update
      parseUpdateUserStatus = A.withObject "UpdateUserStatus" $ \o -> do
        user_id_ <- o A..:?  "user_id"
        status_  <- o A..:?  "status"
        pure $ UpdateUserStatus
          { user_id = user_id_
          , status  = status_
          }
      parseUpdateUser :: A.Value -> AT.Parser Update
      parseUpdateUser = A.withObject "UpdateUser" $ \o -> do
        user_ <- o A..:?  "user"
        pure $ UpdateUser
          { user = user_
          }
      parseUpdateBasicGroup :: A.Value -> AT.Parser Update
      parseUpdateBasicGroup = A.withObject "UpdateBasicGroup" $ \o -> do
        basic_group_ <- o A..:?  "basic_group"
        pure $ UpdateBasicGroup
          { basic_group = basic_group_
          }
      parseUpdateSupergroup :: A.Value -> AT.Parser Update
      parseUpdateSupergroup = A.withObject "UpdateSupergroup" $ \o -> do
        supergroup_ <- o A..:?  "supergroup"
        pure $ UpdateSupergroup
          { supergroup = supergroup_
          }
      parseUpdateSecretChat :: A.Value -> AT.Parser Update
      parseUpdateSecretChat = A.withObject "UpdateSecretChat" $ \o -> do
        secret_chat_ <- o A..:?  "secret_chat"
        pure $ UpdateSecretChat
          { secret_chat = secret_chat_
          }
      parseUpdateUserFullInfo :: A.Value -> AT.Parser Update
      parseUpdateUserFullInfo = A.withObject "UpdateUserFullInfo" $ \o -> do
        user_id_        <- o A..:?  "user_id"
        user_full_info_ <- o A..:?  "user_full_info"
        pure $ UpdateUserFullInfo
          { user_id        = user_id_
          , user_full_info = user_full_info_
          }
      parseUpdateBasicGroupFullInfo :: A.Value -> AT.Parser Update
      parseUpdateBasicGroupFullInfo = A.withObject "UpdateBasicGroupFullInfo" $ \o -> do
        basic_group_id_        <- o A..:?  "basic_group_id"
        basic_group_full_info_ <- o A..:?  "basic_group_full_info"
        pure $ UpdateBasicGroupFullInfo
          { basic_group_id        = basic_group_id_
          , basic_group_full_info = basic_group_full_info_
          }
      parseUpdateSupergroupFullInfo :: A.Value -> AT.Parser Update
      parseUpdateSupergroupFullInfo = A.withObject "UpdateSupergroupFullInfo" $ \o -> do
        supergroup_id_        <- o A..:?  "supergroup_id"
        supergroup_full_info_ <- o A..:?  "supergroup_full_info"
        pure $ UpdateSupergroupFullInfo
          { supergroup_id        = supergroup_id_
          , supergroup_full_info = supergroup_full_info_
          }
      parseUpdateCommunityFullInfo :: A.Value -> AT.Parser Update
      parseUpdateCommunityFullInfo = A.withObject "UpdateCommunityFullInfo" $ \o -> do
        community_id_        <- o A..:?  "community_id"
        community_full_info_ <- o A..:?  "community_full_info"
        pure $ UpdateCommunityFullInfo
          { community_id        = community_id_
          , community_full_info = community_full_info_
          }
      parseUpdateServiceNotification :: A.Value -> AT.Parser Update
      parseUpdateServiceNotification = A.withObject "UpdateServiceNotification" $ \o -> do
        __type_  <- o A..:?  "type"
        content_ <- o A..:?  "content"
        pure $ UpdateServiceNotification
          { __type  = __type_
          , content = content_
          }
      parseUpdateNewOauthRequest :: A.Value -> AT.Parser Update
      parseUpdateNewOauthRequest = A.withObject "UpdateNewOauthRequest" $ \o -> do
        domain_   <- o A..:?  "domain"
        location_ <- o A..:?  "location"
        url_      <- o A..:?  "url"
        pure $ UpdateNewOauthRequest
          { domain   = domain_
          , location = location_
          , url      = url_
          }
      parseUpdateFile :: A.Value -> AT.Parser Update
      parseUpdateFile = A.withObject "UpdateFile" $ \o -> do
        file_ <- o A..:?  "file"
        pure $ UpdateFile
          { file = file_
          }
      parseUpdateFileGenerationStart :: A.Value -> AT.Parser Update
      parseUpdateFileGenerationStart = A.withObject "UpdateFileGenerationStart" $ \o -> do
        generation_id_    <- fmap I.readInt64 <$> o A..:?  "generation_id"
        original_path_    <- o A..:?                       "original_path"
        destination_path_ <- o A..:?                       "destination_path"
        conversion_       <- o A..:?                       "conversion"
        pure $ UpdateFileGenerationStart
          { generation_id    = generation_id_
          , original_path    = original_path_
          , destination_path = destination_path_
          , conversion       = conversion_
          }
      parseUpdateFileGenerationStop :: A.Value -> AT.Parser Update
      parseUpdateFileGenerationStop = A.withObject "UpdateFileGenerationStop" $ \o -> do
        generation_id_ <- fmap I.readInt64 <$> o A..:?  "generation_id"
        pure $ UpdateFileGenerationStop
          { generation_id = generation_id_
          }
      parseUpdateFileDownloads :: A.Value -> AT.Parser Update
      parseUpdateFileDownloads = A.withObject "UpdateFileDownloads" $ \o -> do
        total_size_      <- o A..:?  "total_size"
        total_count_     <- o A..:?  "total_count"
        downloaded_size_ <- o A..:?  "downloaded_size"
        pure $ UpdateFileDownloads
          { total_size      = total_size_
          , total_count     = total_count_
          , downloaded_size = downloaded_size_
          }
      parseUpdateFileAddedToDownloads :: A.Value -> AT.Parser Update
      parseUpdateFileAddedToDownloads = A.withObject "UpdateFileAddedToDownloads" $ \o -> do
        file_download_ <- o A..:?  "file_download"
        counts_        <- o A..:?  "counts"
        pure $ UpdateFileAddedToDownloads
          { file_download = file_download_
          , counts        = counts_
          }
      parseUpdateFileDownload :: A.Value -> AT.Parser Update
      parseUpdateFileDownload = A.withObject "UpdateFileDownload" $ \o -> do
        file_id_       <- o A..:?  "file_id"
        complete_date_ <- o A..:?  "complete_date"
        is_paused_     <- o A..:?  "is_paused"
        counts_        <- o A..:?  "counts"
        pure $ UpdateFileDownload
          { file_id       = file_id_
          , complete_date = complete_date_
          , is_paused     = is_paused_
          , counts        = counts_
          }
      parseUpdateFileRemovedFromDownloads :: A.Value -> AT.Parser Update
      parseUpdateFileRemovedFromDownloads = A.withObject "UpdateFileRemovedFromDownloads" $ \o -> do
        file_id_ <- o A..:?  "file_id"
        counts_  <- o A..:?  "counts"
        pure $ UpdateFileRemovedFromDownloads
          { file_id = file_id_
          , counts  = counts_
          }
      parseUpdateApplicationVerificationRequired :: A.Value -> AT.Parser Update
      parseUpdateApplicationVerificationRequired = A.withObject "UpdateApplicationVerificationRequired" $ \o -> do
        verification_id_      <- o A..:?                       "verification_id"
        nonce_                <- o A..:?                       "nonce"
        cloud_project_number_ <- fmap I.readInt64 <$> o A..:?  "cloud_project_number"
        pure $ UpdateApplicationVerificationRequired
          { verification_id      = verification_id_
          , nonce                = nonce_
          , cloud_project_number = cloud_project_number_
          }
      parseUpdateApplicationRecaptchaVerificationRequired :: A.Value -> AT.Parser Update
      parseUpdateApplicationRecaptchaVerificationRequired = A.withObject "UpdateApplicationRecaptchaVerificationRequired" $ \o -> do
        verification_id_  <- o A..:?  "verification_id"
        _action_          <- o A..:?  "action"
        recaptcha_key_id_ <- o A..:?  "recaptcha_key_id"
        pure $ UpdateApplicationRecaptchaVerificationRequired
          { verification_id  = verification_id_
          , _action          = _action_
          , recaptcha_key_id = recaptcha_key_id_
          }
      parseUpdateCall :: A.Value -> AT.Parser Update
      parseUpdateCall = A.withObject "UpdateCall" $ \o -> do
        call_ <- o A..:?  "call"
        pure $ UpdateCall
          { call = call_
          }
      parseUpdateGroupCall :: A.Value -> AT.Parser Update
      parseUpdateGroupCall = A.withObject "UpdateGroupCall" $ \o -> do
        group_call_ <- o A..:?  "group_call"
        pure $ UpdateGroupCall
          { group_call = group_call_
          }
      parseUpdateGroupCallParticipant :: A.Value -> AT.Parser Update
      parseUpdateGroupCallParticipant = A.withObject "UpdateGroupCallParticipant" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        participant_   <- o A..:?  "participant"
        pure $ UpdateGroupCallParticipant
          { group_call_id = group_call_id_
          , participant   = participant_
          }
      parseUpdateGroupCallParticipants :: A.Value -> AT.Parser Update
      parseUpdateGroupCallParticipants = A.withObject "UpdateGroupCallParticipants" $ \o -> do
        group_call_id_        <- o A..:?                              "group_call_id"
        participant_user_ids_ <- fmap (fmap I.readInt64) <$> o A..:?  "participant_user_ids"
        pure $ UpdateGroupCallParticipants
          { group_call_id        = group_call_id_
          , participant_user_ids = participant_user_ids_
          }
      parseUpdateGroupCallVerificationState :: A.Value -> AT.Parser Update
      parseUpdateGroupCallVerificationState = A.withObject "UpdateGroupCallVerificationState" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        generation_    <- o A..:?  "generation"
        emojis_        <- o A..:?  "emojis"
        pure $ UpdateGroupCallVerificationState
          { group_call_id = group_call_id_
          , generation    = generation_
          , emojis        = emojis_
          }
      parseUpdateNewGroupCallMessage :: A.Value -> AT.Parser Update
      parseUpdateNewGroupCallMessage = A.withObject "UpdateNewGroupCallMessage" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        _message_      <- o A..:?  "message"
        pure $ UpdateNewGroupCallMessage
          { group_call_id = group_call_id_
          , _message      = _message_
          }
      parseUpdateNewGroupCallPaidReaction :: A.Value -> AT.Parser Update
      parseUpdateNewGroupCallPaidReaction = A.withObject "UpdateNewGroupCallPaidReaction" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        sender_id_     <- o A..:?  "sender_id"
        star_count_    <- o A..:?  "star_count"
        pure $ UpdateNewGroupCallPaidReaction
          { group_call_id = group_call_id_
          , sender_id     = sender_id_
          , star_count    = star_count_
          }
      parseUpdateGroupCallMessageSendFailed :: A.Value -> AT.Parser Update
      parseUpdateGroupCallMessageSendFailed = A.withObject "UpdateGroupCallMessageSendFailed" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        _message_id_   <- o A..:?  "message_id"
        _error_        <- o A..:?  "error"
        pure $ UpdateGroupCallMessageSendFailed
          { group_call_id = group_call_id_
          , _message_id   = _message_id_
          , _error        = _error_
          }
      parseUpdateGroupCallMessagesDeleted :: A.Value -> AT.Parser Update
      parseUpdateGroupCallMessagesDeleted = A.withObject "UpdateGroupCallMessagesDeleted" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        _message_ids_  <- o A..:?  "message_ids"
        pure $ UpdateGroupCallMessagesDeleted
          { group_call_id = group_call_id_
          , _message_ids  = _message_ids_
          }
      parseUpdateLiveStoryTopDonors :: A.Value -> AT.Parser Update
      parseUpdateLiveStoryTopDonors = A.withObject "UpdateLiveStoryTopDonors" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        donors_        <- o A..:?  "donors"
        pure $ UpdateLiveStoryTopDonors
          { group_call_id = group_call_id_
          , donors        = donors_
          }
      parseUpdateNewCallSignalingData :: A.Value -> AT.Parser Update
      parseUpdateNewCallSignalingData = A.withObject "UpdateNewCallSignalingData" $ \o -> do
        call_id_ <- o A..:?                       "call_id"
        _data_   <- fmap I.readBytes <$> o A..:?  "data"
        pure $ UpdateNewCallSignalingData
          { call_id = call_id_
          , _data   = _data_
          }
      parseUpdateGiftAuctionState :: A.Value -> AT.Parser Update
      parseUpdateGiftAuctionState = A.withObject "UpdateGiftAuctionState" $ \o -> do
        state_ <- o A..:?  "state"
        pure $ UpdateGiftAuctionState
          { state = state_
          }
      parseUpdateActiveGiftAuctions :: A.Value -> AT.Parser Update
      parseUpdateActiveGiftAuctions = A.withObject "UpdateActiveGiftAuctions" $ \o -> do
        states_ <- o A..:?  "states"
        pure $ UpdateActiveGiftAuctions
          { states = states_
          }
      parseUpdateUserPrivacySettingRules :: A.Value -> AT.Parser Update
      parseUpdateUserPrivacySettingRules = A.withObject "UpdateUserPrivacySettingRules" $ \o -> do
        setting_ <- o A..:?  "setting"
        rules_   <- o A..:?  "rules"
        pure $ UpdateUserPrivacySettingRules
          { setting = setting_
          , rules   = rules_
          }
      parseUpdateUnreadMessageCount :: A.Value -> AT.Parser Update
      parseUpdateUnreadMessageCount = A.withObject "UpdateUnreadMessageCount" $ \o -> do
        chat_list_            <- o A..:?  "chat_list"
        unread_count_         <- o A..:?  "unread_count"
        unread_unmuted_count_ <- o A..:?  "unread_unmuted_count"
        pure $ UpdateUnreadMessageCount
          { chat_list            = chat_list_
          , unread_count         = unread_count_
          , unread_unmuted_count = unread_unmuted_count_
          }
      parseUpdateUnreadChatCount :: A.Value -> AT.Parser Update
      parseUpdateUnreadChatCount = A.withObject "UpdateUnreadChatCount" $ \o -> do
        chat_list_                      <- o A..:?  "chat_list"
        total_count_                    <- o A..:?  "total_count"
        unread_count_                   <- o A..:?  "unread_count"
        unread_unmuted_count_           <- o A..:?  "unread_unmuted_count"
        marked_as_unread_count_         <- o A..:?  "marked_as_unread_count"
        marked_as_unread_unmuted_count_ <- o A..:?  "marked_as_unread_unmuted_count"
        pure $ UpdateUnreadChatCount
          { chat_list                      = chat_list_
          , total_count                    = total_count_
          , unread_count                   = unread_count_
          , unread_unmuted_count           = unread_unmuted_count_
          , marked_as_unread_count         = marked_as_unread_count_
          , marked_as_unread_unmuted_count = marked_as_unread_unmuted_count_
          }
      parseUpdateChatJoinResult :: A.Value -> AT.Parser Update
      parseUpdateChatJoinResult = A.withObject "UpdateChatJoinResult" $ \o -> do
        query_id_ <- fmap I.readInt64 <$> o A..:?  "query_id"
        chat_id_  <- o A..:?                       "chat_id"
        result_   <- o A..:?                       "result"
        pure $ UpdateChatJoinResult
          { query_id = query_id_
          , chat_id  = chat_id_
          , result   = result_
          }
      parseUpdateStory :: A.Value -> AT.Parser Update
      parseUpdateStory = A.withObject "UpdateStory" $ \o -> do
        story_ <- o A..:?  "story"
        pure $ UpdateStory
          { story = story_
          }
      parseUpdateStoryDeleted :: A.Value -> AT.Parser Update
      parseUpdateStoryDeleted = A.withObject "UpdateStoryDeleted" $ \o -> do
        story_poster_chat_id_ <- o A..:?  "story_poster_chat_id"
        story_id_             <- o A..:?  "story_id"
        pure $ UpdateStoryDeleted
          { story_poster_chat_id = story_poster_chat_id_
          , story_id             = story_id_
          }
      parseUpdateStoryPostSucceeded :: A.Value -> AT.Parser Update
      parseUpdateStoryPostSucceeded = A.withObject "UpdateStoryPostSucceeded" $ \o -> do
        story_        <- o A..:?  "story"
        old_story_id_ <- o A..:?  "old_story_id"
        pure $ UpdateStoryPostSucceeded
          { story        = story_
          , old_story_id = old_story_id_
          }
      parseUpdateStoryPostFailed :: A.Value -> AT.Parser Update
      parseUpdateStoryPostFailed = A.withObject "UpdateStoryPostFailed" $ \o -> do
        story_      <- o A..:?  "story"
        _error_     <- o A..:?  "error"
        error_type_ <- o A..:?  "error_type"
        pure $ UpdateStoryPostFailed
          { story      = story_
          , _error     = _error_
          , error_type = error_type_
          }
      parseUpdateChatActiveStories :: A.Value -> AT.Parser Update
      parseUpdateChatActiveStories = A.withObject "UpdateChatActiveStories" $ \o -> do
        active_stories_ <- o A..:?  "active_stories"
        pure $ UpdateChatActiveStories
          { active_stories = active_stories_
          }
      parseUpdateStoryListChatCount :: A.Value -> AT.Parser Update
      parseUpdateStoryListChatCount = A.withObject "UpdateStoryListChatCount" $ \o -> do
        story_list_ <- o A..:?  "story_list"
        chat_count_ <- o A..:?  "chat_count"
        pure $ UpdateStoryListChatCount
          { story_list = story_list_
          , chat_count = chat_count_
          }
      parseUpdateStoryStealthMode :: A.Value -> AT.Parser Update
      parseUpdateStoryStealthMode = A.withObject "UpdateStoryStealthMode" $ \o -> do
        active_until_date_   <- o A..:?  "active_until_date"
        cooldown_until_date_ <- o A..:?  "cooldown_until_date"
        pure $ UpdateStoryStealthMode
          { active_until_date   = active_until_date_
          , cooldown_until_date = cooldown_until_date_
          }
      parseUpdateAllowedBotUsernamePremiumSuffixes :: A.Value -> AT.Parser Update
      parseUpdateAllowedBotUsernamePremiumSuffixes = A.withObject "UpdateAllowedBotUsernamePremiumSuffixes" $ \o -> do
        suffixes_ <- o A..:?  "suffixes"
        pure $ UpdateAllowedBotUsernamePremiumSuffixes
          { suffixes = suffixes_
          }
      parseUpdateTrustedMiniAppBots :: A.Value -> AT.Parser Update
      parseUpdateTrustedMiniAppBots = A.withObject "UpdateTrustedMiniAppBots" $ \o -> do
        bot_user_ids_ <- o A..:?  "bot_user_ids"
        pure $ UpdateTrustedMiniAppBots
          { bot_user_ids = bot_user_ids_
          }
      parseUpdateOption :: A.Value -> AT.Parser Update
      parseUpdateOption = A.withObject "UpdateOption" $ \o -> do
        name_  <- o A..:?  "name"
        value_ <- o A..:?  "value"
        pure $ UpdateOption
          { name  = name_
          , value = value_
          }
      parseUpdateStickerSet :: A.Value -> AT.Parser Update
      parseUpdateStickerSet = A.withObject "UpdateStickerSet" $ \o -> do
        sticker_set_ <- o A..:?  "sticker_set"
        pure $ UpdateStickerSet
          { sticker_set = sticker_set_
          }
      parseUpdateInstalledStickerSets :: A.Value -> AT.Parser Update
      parseUpdateInstalledStickerSets = A.withObject "UpdateInstalledStickerSets" $ \o -> do
        sticker_type_    <- o A..:?                              "sticker_type"
        sticker_set_ids_ <- fmap (fmap I.readInt64) <$> o A..:?  "sticker_set_ids"
        pure $ UpdateInstalledStickerSets
          { sticker_type    = sticker_type_
          , sticker_set_ids = sticker_set_ids_
          }
      parseUpdateTrendingStickerSets :: A.Value -> AT.Parser Update
      parseUpdateTrendingStickerSets = A.withObject "UpdateTrendingStickerSets" $ \o -> do
        sticker_type_ <- o A..:?  "sticker_type"
        sticker_sets_ <- o A..:?  "sticker_sets"
        pure $ UpdateTrendingStickerSets
          { sticker_type = sticker_type_
          , sticker_sets = sticker_sets_
          }
      parseUpdateRecentStickers :: A.Value -> AT.Parser Update
      parseUpdateRecentStickers = A.withObject "UpdateRecentStickers" $ \o -> do
        is_attached_ <- o A..:?  "is_attached"
        sticker_ids_ <- o A..:?  "sticker_ids"
        pure $ UpdateRecentStickers
          { is_attached = is_attached_
          , sticker_ids = sticker_ids_
          }
      parseUpdateFavoriteStickers :: A.Value -> AT.Parser Update
      parseUpdateFavoriteStickers = A.withObject "UpdateFavoriteStickers" $ \o -> do
        sticker_ids_ <- o A..:?  "sticker_ids"
        pure $ UpdateFavoriteStickers
          { sticker_ids = sticker_ids_
          }
      parseUpdateSavedAnimations :: A.Value -> AT.Parser Update
      parseUpdateSavedAnimations = A.withObject "UpdateSavedAnimations" $ \o -> do
        animation_ids_ <- o A..:?  "animation_ids"
        pure $ UpdateSavedAnimations
          { animation_ids = animation_ids_
          }
      parseUpdateSavedNotificationSounds :: A.Value -> AT.Parser Update
      parseUpdateSavedNotificationSounds = A.withObject "UpdateSavedNotificationSounds" $ \o -> do
        notification_sound_ids_ <- fmap (fmap I.readInt64) <$> o A..:?  "notification_sound_ids"
        pure $ UpdateSavedNotificationSounds
          { notification_sound_ids = notification_sound_ids_
          }
      parseUpdateDefaultBackground :: A.Value -> AT.Parser Update
      parseUpdateDefaultBackground = A.withObject "UpdateDefaultBackground" $ \o -> do
        for_dark_theme_ <- o A..:?  "for_dark_theme"
        _background_    <- o A..:?  "background"
        pure $ UpdateDefaultBackground
          { for_dark_theme = for_dark_theme_
          , _background    = _background_
          }
      parseUpdateEmojiChatThemes :: A.Value -> AT.Parser Update
      parseUpdateEmojiChatThemes = A.withObject "UpdateEmojiChatThemes" $ \o -> do
        chat_themes_ <- o A..:?  "chat_themes"
        pure $ UpdateEmojiChatThemes
          { chat_themes = chat_themes_
          }
      parseUpdateAccentColors :: A.Value -> AT.Parser Update
      parseUpdateAccentColors = A.withObject "UpdateAccentColors" $ \o -> do
        colors_                     <- o A..:?  "colors"
        available_accent_color_ids_ <- o A..:?  "available_accent_color_ids"
        pure $ UpdateAccentColors
          { colors                     = colors_
          , available_accent_color_ids = available_accent_color_ids_
          }
      parseUpdateProfileAccentColors :: A.Value -> AT.Parser Update
      parseUpdateProfileAccentColors = A.withObject "UpdateProfileAccentColors" $ \o -> do
        _colors_                    <- o A..:?  "colors"
        available_accent_color_ids_ <- o A..:?  "available_accent_color_ids"
        pure $ UpdateProfileAccentColors
          { _colors                    = _colors_
          , available_accent_color_ids = available_accent_color_ids_
          }
      parseUpdateWebBrowserSettings :: A.Value -> AT.Parser Update
      parseUpdateWebBrowserSettings = A.withObject "UpdateWebBrowserSettings" $ \o -> do
        settings_ <- o A..:?  "settings"
        pure $ UpdateWebBrowserSettings
          { settings = settings_
          }
      parseUpdateLanguagePackStrings :: A.Value -> AT.Parser Update
      parseUpdateLanguagePackStrings = A.withObject "UpdateLanguagePackStrings" $ \o -> do
        localization_target_ <- o A..:?  "localization_target"
        language_pack_id_    <- o A..:?  "language_pack_id"
        strings_             <- o A..:?  "strings"
        pure $ UpdateLanguagePackStrings
          { localization_target = localization_target_
          , language_pack_id    = language_pack_id_
          , strings             = strings_
          }
      parseUpdateConnectionState :: A.Value -> AT.Parser Update
      parseUpdateConnectionState = A.withObject "UpdateConnectionState" $ \o -> do
        _state_ <- o A..:?  "state"
        pure $ UpdateConnectionState
          { _state = _state_
          }
      parseUpdateWebProxyCarrierOpened :: A.Value -> AT.Parser Update
      parseUpdateWebProxyCarrierOpened = A.withObject "UpdateWebProxyCarrierOpened" $ \o -> do
        carrier_ <- o A..:?  "carrier"
        pure $ UpdateWebProxyCarrierOpened
          { carrier = carrier_
          }
      parseUpdateWebProxyCarrierData :: A.Value -> AT.Parser Update
      parseUpdateWebProxyCarrierData = A.withObject "UpdateWebProxyCarrierData" $ \o -> do
        carrier_id_ <- o A..:?                       "carrier_id"
        _data_      <- fmap I.readBytes <$> o A..:?  "data"
        pure $ UpdateWebProxyCarrierData
          { carrier_id = carrier_id_
          , _data      = _data_
          }
      parseUpdateWebProxyCarrierClosed :: A.Value -> AT.Parser Update
      parseUpdateWebProxyCarrierClosed = A.withObject "UpdateWebProxyCarrierClosed" $ \o -> do
        carrier_id_ <- o A..:?  "carrier_id"
        pure $ UpdateWebProxyCarrierClosed
          { carrier_id = carrier_id_
          }
      parseUpdateFreezeState :: A.Value -> AT.Parser Update
      parseUpdateFreezeState = A.withObject "UpdateFreezeState" $ \o -> do
        is_frozen_     <- o A..:?  "is_frozen"
        freezing_date_ <- o A..:?  "freezing_date"
        deletion_date_ <- o A..:?  "deletion_date"
        appeal_link_   <- o A..:?  "appeal_link"
        pure $ UpdateFreezeState
          { is_frozen     = is_frozen_
          , freezing_date = freezing_date_
          , deletion_date = deletion_date_
          , appeal_link   = appeal_link_
          }
      parseUpdateAgeVerificationParameters :: A.Value -> AT.Parser Update
      parseUpdateAgeVerificationParameters = A.withObject "UpdateAgeVerificationParameters" $ \o -> do
        parameters_ <- o A..:?  "parameters"
        pure $ UpdateAgeVerificationParameters
          { parameters = parameters_
          }
      parseUpdateTermsOfService :: A.Value -> AT.Parser Update
      parseUpdateTermsOfService = A.withObject "UpdateTermsOfService" $ \o -> do
        terms_of_service_id_ <- o A..:?  "terms_of_service_id"
        terms_of_service_    <- o A..:?  "terms_of_service"
        pure $ UpdateTermsOfService
          { terms_of_service_id = terms_of_service_id_
          , terms_of_service    = terms_of_service_
          }
      parseUpdateUnconfirmedSession :: A.Value -> AT.Parser Update
      parseUpdateUnconfirmedSession = A.withObject "UpdateUnconfirmedSession" $ \o -> do
        session_                   <- o A..:?  "session"
        unconfirmed_session_count_ <- o A..:?  "unconfirmed_session_count"
        pure $ UpdateUnconfirmedSession
          { session                   = session_
          , unconfirmed_session_count = unconfirmed_session_count_
          }
      parseUpdateAttachmentMenuBots :: A.Value -> AT.Parser Update
      parseUpdateAttachmentMenuBots = A.withObject "UpdateAttachmentMenuBots" $ \o -> do
        bots_ <- o A..:?  "bots"
        pure $ UpdateAttachmentMenuBots
          { bots = bots_
          }
      parseUpdateWebAppMessageSent :: A.Value -> AT.Parser Update
      parseUpdateWebAppMessageSent = A.withObject "UpdateWebAppMessageSent" $ \o -> do
        web_app_launch_id_ <- fmap I.readInt64 <$> o A..:?  "web_app_launch_id"
        pure $ UpdateWebAppMessageSent
          { web_app_launch_id = web_app_launch_id_
          }
      parseUpdateActiveEmojiReactions :: A.Value -> AT.Parser Update
      parseUpdateActiveEmojiReactions = A.withObject "UpdateActiveEmojiReactions" $ \o -> do
        emojis_ <- o A..:?  "emojis"
        pure $ UpdateActiveEmojiReactions
          { emojis = emojis_
          }
      parseUpdateAvailableMessageEffects :: A.Value -> AT.Parser Update
      parseUpdateAvailableMessageEffects = A.withObject "UpdateAvailableMessageEffects" $ \o -> do
        reaction_effect_ids_ <- fmap (fmap I.readInt64) <$> o A..:?  "reaction_effect_ids"
        sticker_effect_ids_  <- fmap (fmap I.readInt64) <$> o A..:?  "sticker_effect_ids"
        pure $ UpdateAvailableMessageEffects
          { reaction_effect_ids = reaction_effect_ids_
          , sticker_effect_ids  = sticker_effect_ids_
          }
      parseUpdateDefaultReactionType :: A.Value -> AT.Parser Update
      parseUpdateDefaultReactionType = A.withObject "UpdateDefaultReactionType" $ \o -> do
        reaction_type_ <- o A..:?  "reaction_type"
        pure $ UpdateDefaultReactionType
          { reaction_type = reaction_type_
          }
      parseUpdateDefaultPaidReactionType :: A.Value -> AT.Parser Update
      parseUpdateDefaultPaidReactionType = A.withObject "UpdateDefaultPaidReactionType" $ \o -> do
        ___type_ <- o A..:?  "type"
        pure $ UpdateDefaultPaidReactionType
          { ___type = ___type_
          }
      parseUpdateSavedMessagesTags :: A.Value -> AT.Parser Update
      parseUpdateSavedMessagesTags = A.withObject "UpdateSavedMessagesTags" $ \o -> do
        saved_messages_topic_id_ <- o A..:?  "saved_messages_topic_id"
        tags_                    <- o A..:?  "tags"
        pure $ UpdateSavedMessagesTags
          { saved_messages_topic_id = saved_messages_topic_id_
          , tags                    = tags_
          }
      parseUpdateActiveLiveLocationMessages :: A.Value -> AT.Parser Update
      parseUpdateActiveLiveLocationMessages = A.withObject "UpdateActiveLiveLocationMessages" $ \o -> do
        __messages_ <- o A..:?  "messages"
        pure $ UpdateActiveLiveLocationMessages
          { __messages = __messages_
          }
      parseUpdateOwnedStarCount :: A.Value -> AT.Parser Update
      parseUpdateOwnedStarCount = A.withObject "UpdateOwnedStarCount" $ \o -> do
        star_amount_ <- o A..:?  "star_amount"
        pure $ UpdateOwnedStarCount
          { star_amount = star_amount_
          }
      parseUpdateOwnedGramCount :: A.Value -> AT.Parser Update
      parseUpdateOwnedGramCount = A.withObject "UpdateOwnedGramCount" $ \o -> do
        gram_amount_ <- o A..:?  "gram_amount"
        pure $ UpdateOwnedGramCount
          { gram_amount = gram_amount_
          }
      parseUpdateTonWalletState :: A.Value -> AT.Parser Update
      parseUpdateTonWalletState = A.withObject "UpdateTonWalletState" $ \o -> do
        __state_ <- o A..:?  "state"
        pure $ UpdateTonWalletState
          { __state = __state_
          }
      parseUpdateTonWalletGaslessTransfersInfo :: A.Value -> AT.Parser Update
      parseUpdateTonWalletGaslessTransfersInfo = A.withObject "UpdateTonWalletGaslessTransfersInfo" $ \o -> do
        _info_ <- o A..:?  "info"
        pure $ UpdateTonWalletGaslessTransfersInfo
          { _info = _info_
          }
      parseUpdateTonWalletTonConnectSession :: A.Value -> AT.Parser Update
      parseUpdateTonWalletTonConnectSession = A.withObject "UpdateTonWalletTonConnectSession" $ \o -> do
        _session_ <- o A..:?  "session"
        pure $ UpdateTonWalletTonConnectSession
          { _session = _session_
          }
      parseUpdateTonWalletTonConnectSessionDisconnectRequired :: A.Value -> AT.Parser Update
      parseUpdateTonWalletTonConnectSessionDisconnectRequired = A.withObject "UpdateTonWalletTonConnectSessionDisconnectRequired" $ \o -> do
        session_ids_ <- fmap (fmap I.readInt64) <$> o A..:?  "session_ids"
        pure $ UpdateTonWalletTonConnectSessionDisconnectRequired
          { session_ids = session_ids_
          }
      parseUpdateChatRevenueAmount :: A.Value -> AT.Parser Update
      parseUpdateChatRevenueAmount = A.withObject "UpdateChatRevenueAmount" $ \o -> do
        chat_id_        <- o A..:?  "chat_id"
        revenue_amount_ <- o A..:?  "revenue_amount"
        pure $ UpdateChatRevenueAmount
          { chat_id        = chat_id_
          , revenue_amount = revenue_amount_
          }
      parseUpdateStarRevenueStatus :: A.Value -> AT.Parser Update
      parseUpdateStarRevenueStatus = A.withObject "UpdateStarRevenueStatus" $ \o -> do
        owner_id_ <- o A..:?  "owner_id"
        _status_  <- o A..:?  "status"
        pure $ UpdateStarRevenueStatus
          { owner_id = owner_id_
          , _status  = _status_
          }
      parseUpdateGramRevenueStatus :: A.Value -> AT.Parser Update
      parseUpdateGramRevenueStatus = A.withObject "UpdateGramRevenueStatus" $ \o -> do
        __status_ <- o A..:?  "status"
        pure $ UpdateGramRevenueStatus
          { __status = __status_
          }
      parseUpdateSpeechRecognitionTrial :: A.Value -> AT.Parser Update
      parseUpdateSpeechRecognitionTrial = A.withObject "UpdateSpeechRecognitionTrial" $ \o -> do
        max_media_duration_ <- o A..:?  "max_media_duration"
        weekly_count_       <- o A..:?  "weekly_count"
        left_count_         <- o A..:?  "left_count"
        next_reset_date_    <- o A..:?  "next_reset_date"
        pure $ UpdateSpeechRecognitionTrial
          { max_media_duration = max_media_duration_
          , weekly_count       = weekly_count_
          , left_count         = left_count_
          , next_reset_date    = next_reset_date_
          }
      parseUpdateSpeechRecognitionInFile :: A.Value -> AT.Parser Update
      parseUpdateSpeechRecognitionInFile = A.withObject "UpdateSpeechRecognitionInFile" $ \o -> do
        recognition_id_ <- fmap I.readInt64 <$> o A..:?  "recognition_id"
        partial_text_   <- o A..:?                       "partial_text"
        pure $ UpdateSpeechRecognitionInFile
          { recognition_id = recognition_id_
          , partial_text   = partial_text_
          }
      parseUpdateGroupCallMessageLevels :: A.Value -> AT.Parser Update
      parseUpdateGroupCallMessageLevels = A.withObject "UpdateGroupCallMessageLevels" $ \o -> do
        levels_ <- o A..:?  "levels"
        pure $ UpdateGroupCallMessageLevels
          { levels = levels_
          }
      parseUpdateDiceEmojis :: A.Value -> AT.Parser Update
      parseUpdateDiceEmojis = A.withObject "UpdateDiceEmojis" $ \o -> do
        emojis_ <- o A..:?  "emojis"
        pure $ UpdateDiceEmojis
          { emojis = emojis_
          }
      parseUpdateStakeDiceState :: A.Value -> AT.Parser Update
      parseUpdateStakeDiceState = A.withObject "UpdateStakeDiceState" $ \o -> do
        ___state_ <- o A..:?  "state"
        pure $ UpdateStakeDiceState
          { ___state = ___state_
          }
      parseUpdateAnimatedEmojiMessageClicked :: A.Value -> AT.Parser Update
      parseUpdateAnimatedEmojiMessageClicked = A.withObject "UpdateAnimatedEmojiMessageClicked" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        sticker_    <- o A..:?  "sticker"
        pure $ UpdateAnimatedEmojiMessageClicked
          { chat_id    = chat_id_
          , message_id = message_id_
          , sticker    = sticker_
          }
      parseUpdateAnimationSearchParameters :: A.Value -> AT.Parser Update
      parseUpdateAnimationSearchParameters = A.withObject "UpdateAnimationSearchParameters" $ \o -> do
        provider_ <- o A..:?  "provider"
        emojis_   <- o A..:?  "emojis"
        pure $ UpdateAnimationSearchParameters
          { provider = provider_
          , emojis   = emojis_
          }
      parseUpdateTextCompositionStyles :: A.Value -> AT.Parser Update
      parseUpdateTextCompositionStyles = A.withObject "UpdateTextCompositionStyles" $ \o -> do
        styles_ <- o A..:?  "styles"
        pure $ UpdateTextCompositionStyles
          { styles = styles_
          }
      parseUpdateSuggestedActions :: A.Value -> AT.Parser Update
      parseUpdateSuggestedActions = A.withObject "UpdateSuggestedActions" $ \o -> do
        added_actions_   <- o A..:?  "added_actions"
        removed_actions_ <- o A..:?  "removed_actions"
        pure $ UpdateSuggestedActions
          { added_actions   = added_actions_
          , removed_actions = removed_actions_
          }
      parseUpdateSpeedLimitNotification :: A.Value -> AT.Parser Update
      parseUpdateSpeedLimitNotification = A.withObject "UpdateSpeedLimitNotification" $ \o -> do
        is_upload_ <- o A..:?  "is_upload"
        pure $ UpdateSpeedLimitNotification
          { is_upload = is_upload_
          }
      parseUpdateContactCloseBirthdays :: A.Value -> AT.Parser Update
      parseUpdateContactCloseBirthdays = A.withObject "UpdateContactCloseBirthdays" $ \o -> do
        close_birthday_users_ <- o A..:?  "close_birthday_users"
        pure $ UpdateContactCloseBirthdays
          { close_birthday_users = close_birthday_users_
          }
      parseUpdateAutosaveSettings :: A.Value -> AT.Parser Update
      parseUpdateAutosaveSettings = A.withObject "UpdateAutosaveSettings" $ \o -> do
        _scope_    <- o A..:?  "scope"
        _settings_ <- o A..:?  "settings"
        pure $ UpdateAutosaveSettings
          { _scope    = _scope_
          , _settings = _settings_
          }
      parseUpdateBusinessConnection :: A.Value -> AT.Parser Update
      parseUpdateBusinessConnection = A.withObject "UpdateBusinessConnection" $ \o -> do
        connection_ <- o A..:?  "connection"
        pure $ UpdateBusinessConnection
          { connection = connection_
          }
      parseUpdateNewBusinessMessage :: A.Value -> AT.Parser Update
      parseUpdateNewBusinessMessage = A.withObject "UpdateNewBusinessMessage" $ \o -> do
        connection_id_ <- o A..:?  "connection_id"
        __message_     <- o A..:?  "message"
        pure $ UpdateNewBusinessMessage
          { connection_id = connection_id_
          , __message     = __message_
          }
      parseUpdateBusinessMessageEdited :: A.Value -> AT.Parser Update
      parseUpdateBusinessMessageEdited = A.withObject "UpdateBusinessMessageEdited" $ \o -> do
        connection_id_ <- o A..:?  "connection_id"
        __message_     <- o A..:?  "message"
        pure $ UpdateBusinessMessageEdited
          { connection_id = connection_id_
          , __message     = __message_
          }
      parseUpdateBusinessMessagesDeleted :: A.Value -> AT.Parser Update
      parseUpdateBusinessMessagesDeleted = A.withObject "UpdateBusinessMessagesDeleted" $ \o -> do
        connection_id_ <- o A..:?  "connection_id"
        chat_id_       <- o A..:?  "chat_id"
        message_ids_   <- o A..:?  "message_ids"
        pure $ UpdateBusinessMessagesDeleted
          { connection_id = connection_id_
          , chat_id       = chat_id_
          , message_ids   = message_ids_
          }
      parseUpdateNewInlineQuery :: A.Value -> AT.Parser Update
      parseUpdateNewInlineQuery = A.withObject "UpdateNewInlineQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        user_location_  <- o A..:?                       "user_location"
        chat_type_      <- o A..:?                       "chat_type"
        query_          <- o A..:?                       "query"
        offset_         <- o A..:?                       "offset"
        pure $ UpdateNewInlineQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , user_location  = user_location_
          , chat_type      = chat_type_
          , query          = query_
          , offset         = offset_
          }
      parseUpdateNewChosenInlineResult :: A.Value -> AT.Parser Update
      parseUpdateNewChosenInlineResult = A.withObject "UpdateNewChosenInlineResult" $ \o -> do
        sender_user_id_    <- o A..:?  "sender_user_id"
        user_location_     <- o A..:?  "user_location"
        query_             <- o A..:?  "query"
        result_id_         <- o A..:?  "result_id"
        inline_message_id_ <- o A..:?  "inline_message_id"
        pure $ UpdateNewChosenInlineResult
          { sender_user_id    = sender_user_id_
          , user_location     = user_location_
          , query             = query_
          , result_id         = result_id_
          , inline_message_id = inline_message_id_
          }
      parseUpdateNewGuestQuery :: A.Value -> AT.Parser Update
      parseUpdateNewGuestQuery = A.withObject "UpdateNewGuestQuery" $ \o -> do
        _id_                <- fmap I.readInt64 <$> o A..:?  "id"
        message_            <- o A..:?                       "message"
        reference_messages_ <- o A..:?                       "reference_messages"
        pure $ UpdateNewGuestQuery
          { _id                = _id_
          , message            = message_
          , reference_messages = reference_messages_
          }
      parseUpdateNewCallbackQuery :: A.Value -> AT.Parser Update
      parseUpdateNewCallbackQuery = A.withObject "UpdateNewCallbackQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        chat_id_        <- o A..:?                       "chat_id"
        message_id_     <- o A..:?                       "message_id"
        chat_instance_  <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        payload_        <- o A..:?                       "payload"
        pure $ UpdateNewCallbackQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , chat_id        = chat_id_
          , message_id     = message_id_
          , chat_instance  = chat_instance_
          , payload        = payload_
          }
      parseUpdateNewInlineCallbackQuery :: A.Value -> AT.Parser Update
      parseUpdateNewInlineCallbackQuery = A.withObject "UpdateNewInlineCallbackQuery" $ \o -> do
        _id_               <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_    <- o A..:?                       "sender_user_id"
        inline_message_id_ <- o A..:?                       "inline_message_id"
        chat_instance_     <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        payload_           <- o A..:?                       "payload"
        pure $ UpdateNewInlineCallbackQuery
          { _id               = _id_
          , sender_user_id    = sender_user_id_
          , inline_message_id = inline_message_id_
          , chat_instance     = chat_instance_
          , payload           = payload_
          }
      parseUpdateNewBusinessCallbackQuery :: A.Value -> AT.Parser Update
      parseUpdateNewBusinessCallbackQuery = A.withObject "UpdateNewBusinessCallbackQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        connection_id_  <- o A..:?                       "connection_id"
        __message_      <- o A..:?                       "message"
        chat_instance_  <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        payload_        <- o A..:?                       "payload"
        pure $ UpdateNewBusinessCallbackQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , connection_id  = connection_id_
          , __message      = __message_
          , chat_instance  = chat_instance_
          , payload        = payload_
          }
      parseUpdateNewWidgetQuery :: A.Value -> AT.Parser Update
      parseUpdateNewWidgetQuery = A.withObject "UpdateNewWidgetQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        chat_id_        <- o A..:?                       "chat_id"
        message_id_     <- o A..:?                       "message_id"
        chat_instance_  <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        _chat_type_     <- o A..:?                       "chat_type"
        query_type_     <- o A..:?                       "query_type"
        _data_          <- fmap I.readBytes <$> o A..:?  "data"
        widget_id_      <- fmap I.readInt64 <$> o A..:?  "widget_id"
        wallet_card_    <- o A..:?                       "wallet_card"
        pure $ UpdateNewWidgetQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , chat_id        = chat_id_
          , message_id     = message_id_
          , chat_instance  = chat_instance_
          , _chat_type     = _chat_type_
          , query_type     = query_type_
          , _data          = _data_
          , widget_id      = widget_id_
          , wallet_card    = wallet_card_
          }
      parseUpdateNewInlineWidgetQuery :: A.Value -> AT.Parser Update
      parseUpdateNewInlineWidgetQuery = A.withObject "UpdateNewInlineWidgetQuery" $ \o -> do
        _id_               <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_    <- o A..:?                       "sender_user_id"
        inline_message_id_ <- o A..:?                       "inline_message_id"
        chat_instance_     <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        _chat_type_        <- o A..:?                       "chat_type"
        query_type_        <- o A..:?                       "query_type"
        _data_             <- fmap I.readBytes <$> o A..:?  "data"
        widget_id_         <- fmap I.readInt64 <$> o A..:?  "widget_id"
        wallet_card_       <- o A..:?                       "wallet_card"
        pure $ UpdateNewInlineWidgetQuery
          { _id               = _id_
          , sender_user_id    = sender_user_id_
          , inline_message_id = inline_message_id_
          , chat_instance     = chat_instance_
          , _chat_type        = _chat_type_
          , query_type        = query_type_
          , _data             = _data_
          , widget_id         = widget_id_
          , wallet_card       = wallet_card_
          }
      parseUpdateNewWidgetCopyQuery :: A.Value -> AT.Parser Update
      parseUpdateNewWidgetCopyQuery = A.withObject "UpdateNewWidgetCopyQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        query_type_     <- o A..:?                       "query_type"
        _data_          <- fmap I.readBytes <$> o A..:?  "data"
        widget_id_      <- fmap I.readInt64 <$> o A..:?  "widget_id"
        wallet_card_    <- o A..:?                       "wallet_card"
        pure $ UpdateNewWidgetCopyQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , query_type     = query_type_
          , _data          = _data_
          , widget_id      = widget_id_
          , wallet_card    = wallet_card_
          }
      parseUpdateNewBotProfileWidgetQuery :: A.Value -> AT.Parser Update
      parseUpdateNewBotProfileWidgetQuery = A.withObject "UpdateNewBotProfileWidgetQuery" $ \o -> do
        _id_            <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_ <- o A..:?                       "sender_user_id"
        query_type_     <- o A..:?                       "query_type"
        _data_          <- fmap I.readBytes <$> o A..:?  "data"
        wallet_card_    <- o A..:?                       "wallet_card"
        pure $ UpdateNewBotProfileWidgetQuery
          { _id            = _id_
          , sender_user_id = sender_user_id_
          , query_type     = query_type_
          , _data          = _data_
          , wallet_card    = wallet_card_
          }
      parseUpdateNewShippingQuery :: A.Value -> AT.Parser Update
      parseUpdateNewShippingQuery = A.withObject "UpdateNewShippingQuery" $ \o -> do
        _id_              <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_   <- o A..:?                       "sender_user_id"
        invoice_payload_  <- o A..:?                       "invoice_payload"
        shipping_address_ <- o A..:?                       "shipping_address"
        pure $ UpdateNewShippingQuery
          { _id              = _id_
          , sender_user_id   = sender_user_id_
          , invoice_payload  = invoice_payload_
          , shipping_address = shipping_address_
          }
      parseUpdateNewPreCheckoutQuery :: A.Value -> AT.Parser Update
      parseUpdateNewPreCheckoutQuery = A.withObject "UpdateNewPreCheckoutQuery" $ \o -> do
        _id_                <- fmap I.readInt64 <$> o A..:?  "id"
        sender_user_id_     <- o A..:?                       "sender_user_id"
        currency_           <- o A..:?                       "currency"
        total_amount_       <- o A..:?                       "total_amount"
        _invoice_payload_   <- fmap I.readBytes <$> o A..:?  "invoice_payload"
        shipping_option_id_ <- o A..:?                       "shipping_option_id"
        order_info_         <- o A..:?                       "order_info"
        pure $ UpdateNewPreCheckoutQuery
          { _id                = _id_
          , sender_user_id     = sender_user_id_
          , currency           = currency_
          , total_amount       = total_amount_
          , _invoice_payload   = _invoice_payload_
          , shipping_option_id = shipping_option_id_
          , order_info         = order_info_
          }
      parseUpdateNewCustomEvent :: A.Value -> AT.Parser Update
      parseUpdateNewCustomEvent = A.withObject "UpdateNewCustomEvent" $ \o -> do
        event_ <- o A..:?  "event"
        pure $ UpdateNewCustomEvent
          { event = event_
          }
      parseUpdateNewCustomQuery :: A.Value -> AT.Parser Update
      parseUpdateNewCustomQuery = A.withObject "UpdateNewCustomQuery" $ \o -> do
        _id_     <- fmap I.readInt64 <$> o A..:?  "id"
        __data_  <- o A..:?                       "data"
        timeout_ <- o A..:?                       "timeout"
        pure $ UpdateNewCustomQuery
          { _id     = _id_
          , __data  = __data_
          , timeout = timeout_
          }
      parseUpdateUserSubscription :: A.Value -> AT.Parser Update
      parseUpdateUserSubscription = A.withObject "UpdateUserSubscription" $ \o -> do
        user_id_           <- o A..:?  "user_id"
        _payload_          <- o A..:?  "payload"
        is_canceled_       <- o A..:?  "is_canceled"
        is_restored_       <- o A..:?  "is_restored"
        is_payment_failed_ <- o A..:?  "is_payment_failed"
        pure $ UpdateUserSubscription
          { user_id           = user_id_
          , _payload          = _payload_
          , is_canceled       = is_canceled_
          , is_restored       = is_restored_
          , is_payment_failed = is_payment_failed_
          }
      parseUpdatePoll :: A.Value -> AT.Parser Update
      parseUpdatePoll = A.withObject "UpdatePoll" $ \o -> do
        poll_ <- o A..:?  "poll"
        pure $ UpdatePoll
          { poll = poll_
          }
      parseUpdatePollAnswer :: A.Value -> AT.Parser Update
      parseUpdatePollAnswer = A.withObject "UpdatePollAnswer" $ \o -> do
        poll_id_          <- fmap I.readInt64 <$> o A..:?  "poll_id"
        voter_id_         <- o A..:?                       "voter_id"
        option_ids_       <- o A..:?                       "option_ids"
        option_positions_ <- o A..:?                       "option_positions"
        pure $ UpdatePollAnswer
          { poll_id          = poll_id_
          , voter_id         = voter_id_
          , option_ids       = option_ids_
          , option_positions = option_positions_
          }
      parseUpdateManagedBot :: A.Value -> AT.Parser Update
      parseUpdateManagedBot = A.withObject "UpdateManagedBot" $ \o -> do
        user_id_     <- o A..:?  "user_id"
        bot_user_id_ <- o A..:?  "bot_user_id"
        pure $ UpdateManagedBot
          { user_id     = user_id_
          , bot_user_id = bot_user_id_
          }
      parseUpdateChatMember :: A.Value -> AT.Parser Update
      parseUpdateChatMember = A.withObject "UpdateChatMember" $ \o -> do
        chat_id_                     <- o A..:?  "chat_id"
        actor_user_id_               <- o A..:?  "actor_user_id"
        date_                        <- o A..:?  "date"
        invite_link_                 <- o A..:?  "invite_link"
        via_join_request_            <- o A..:?  "via_join_request"
        via_chat_folder_invite_link_ <- o A..:?  "via_chat_folder_invite_link"
        old_chat_member_             <- o A..:?  "old_chat_member"
        new_chat_member_             <- o A..:?  "new_chat_member"
        pure $ UpdateChatMember
          { chat_id                     = chat_id_
          , actor_user_id               = actor_user_id_
          , date                        = date_
          , invite_link                 = invite_link_
          , via_join_request            = via_join_request_
          , via_chat_folder_invite_link = via_chat_folder_invite_link_
          , old_chat_member             = old_chat_member_
          , new_chat_member             = new_chat_member_
          }
      parseUpdateNewChatJoinRequest :: A.Value -> AT.Parser Update
      parseUpdateNewChatJoinRequest = A.withObject "UpdateNewChatJoinRequest" $ \o -> do
        chat_id_      <- o A..:?                       "chat_id"
        request_      <- o A..:?                       "request"
        user_chat_id_ <- o A..:?                       "user_chat_id"
        invite_link_  <- o A..:?                       "invite_link"
        query_id_     <- fmap I.readInt64 <$> o A..:?  "query_id"
        pure $ UpdateNewChatJoinRequest
          { chat_id      = chat_id_
          , request      = request_
          , user_chat_id = user_chat_id_
          , invite_link  = invite_link_
          , query_id     = query_id_
          }
      parseUpdateChatBoost :: A.Value -> AT.Parser Update
      parseUpdateChatBoost = A.withObject "UpdateChatBoost" $ \o -> do
        chat_id_ <- o A..:?  "chat_id"
        boost_   <- o A..:?  "boost"
        pure $ UpdateChatBoost
          { chat_id = chat_id_
          , boost   = boost_
          }
      parseUpdateMessageReaction :: A.Value -> AT.Parser Update
      parseUpdateMessageReaction = A.withObject "UpdateMessageReaction" $ \o -> do
        chat_id_            <- o A..:?  "chat_id"
        message_id_         <- o A..:?  "message_id"
        actor_id_           <- o A..:?  "actor_id"
        date_               <- o A..:?  "date"
        old_reaction_types_ <- o A..:?  "old_reaction_types"
        new_reaction_types_ <- o A..:?  "new_reaction_types"
        pure $ UpdateMessageReaction
          { chat_id            = chat_id_
          , message_id         = message_id_
          , actor_id           = actor_id_
          , date               = date_
          , old_reaction_types = old_reaction_types_
          , new_reaction_types = new_reaction_types_
          }
      parseUpdateMessageReactions :: A.Value -> AT.Parser Update
      parseUpdateMessageReactions = A.withObject "UpdateMessageReactions" $ \o -> do
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        date_       <- o A..:?  "date"
        reactions_  <- o A..:?  "reactions"
        pure $ UpdateMessageReactions
          { chat_id    = chat_id_
          , message_id = message_id_
          , date       = date_
          , reactions  = reactions_
          }
      parseUpdatePaidMediaPurchased :: A.Value -> AT.Parser Update
      parseUpdatePaidMediaPurchased = A.withObject "UpdatePaidMediaPurchased" $ \o -> do
        user_id_  <- o A..:?  "user_id"
        _payload_ <- o A..:?  "payload"
        pure $ UpdatePaidMediaPurchased
          { user_id  = user_id_
          , _payload = _payload_
          }
  parseJSON _ = mempty

