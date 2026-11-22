module TD.Data.Message
  (Message(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.MessageSendingState as MessageSendingState
import qualified TD.Data.MessageSchedulingState as MessageSchedulingState
import qualified TD.Data.MessageForwardInfo as MessageForwardInfo
import qualified TD.Data.MessageImportInfo as MessageImportInfo
import qualified TD.Data.MessageInteractionInfo as MessageInteractionInfo
import qualified TD.Data.UnreadReaction as UnreadReaction
import qualified TD.Data.FactCheck as FactCheck
import qualified TD.Data.SuggestedPostInfo as SuggestedPostInfo
import qualified TD.Data.MessageReplyTo as MessageReplyTo
import qualified TD.Data.MessageTopic as MessageTopic
import qualified TD.Data.MessageSelfDestructType as MessageSelfDestructType
import qualified Data.Text as T
import qualified TD.Data.RestrictionInfo as RestrictionInfo
import qualified TD.Data.MessageContent as MessageContent
import qualified TD.Data.EphemeralMessageContent as EphemeralMessageContent
import qualified TD.Data.ReplyMarkup as ReplyMarkup

data Message
  = Message -- ^ Describes a message
    { _id                         :: Maybe Int                                             -- ^ Message identifier; unique for the chat to which the message belongs
    , sender_id                   :: Maybe MessageSender.MessageSender                     -- ^ Identifier of the sender of the message
    , receiver_id                 :: Maybe MessageSender.MessageSender                     -- ^ Identifier of the user or the chat that received the ephemeral message; may be null. Always null for non-ephemeral messages
    , chat_id                     :: Maybe Int                                             -- ^ Chat identifier
    , sending_state               :: Maybe MessageSendingState.MessageSendingState         -- ^ The sending state of the message; may be null if the message isn't being sent and didn't fail to be sent
    , scheduling_state            :: Maybe MessageSchedulingState.MessageSchedulingState   -- ^ The scheduling state of the message; may be null if the message isn't scheduled
    , is_outgoing                 :: Maybe Bool                                            -- ^ True, if the message is outgoing
    , is_pinned                   :: Maybe Bool                                            -- ^ True, if the message is pinned
    , is_from_offline             :: Maybe Bool                                            -- ^ True, if the message was sent because of a scheduled action by the message sender, for example, as an away or greeting service message
    , can_be_saved                :: Maybe Bool                                            -- ^ True, if the content of the message can be saved locally
    , has_timestamped_media       :: Maybe Bool                                            -- ^ True, if media timestamp entities refer to media in this message as opposed to media in the replied-to message
    , is_channel_post             :: Maybe Bool                                            -- ^ True, if the message is a channel post. All messages to channels are channel posts; all other messages are not channel posts
    , is_paid_star_suggested_post :: Maybe Bool                                            -- ^ True, if the message is a suggested channel post that was paid for in Telegram Stars; a warning must be shown if the message is deleted in less than getOption("suggested_post_lifetime_min") seconds after sending
    , is_paid_gram_suggested_post :: Maybe Bool                                            -- ^ True, if the message is a suggested channel post that was paid for in TON Grams; a warning must be shown if the message is deleted in less than getOption("suggested_post_lifetime_min") seconds after sending
    , contains_unread_mention     :: Maybe Bool                                            -- ^ True, if the message contains an unread mention for the current user
    , contains_unread_poll_votes  :: Maybe Bool                                            -- ^ True, if the message is a poll message with unread votes
    , date                        :: Maybe Int                                             -- ^ Point in time (Unix timestamp) when the message was sent; 0 for scheduled messages
    , edit_date                   :: Maybe Int                                             -- ^ Point in time (Unix timestamp) when the message was last edited; 0 for scheduled messages. If getOption("show_message_edit_date_by_default") is true, then the date must be shown along with the message instead of the date when the message was sent
    , forward_info                :: Maybe MessageForwardInfo.MessageForwardInfo           -- ^ Information about the initial message sender; may be null if none or unknown
    , import_info                 :: Maybe MessageImportInfo.MessageImportInfo             -- ^ Information about the initial message for messages created with importMessages; may be null if the message isn't imported
    , interaction_info            :: Maybe MessageInteractionInfo.MessageInteractionInfo   -- ^ Information about interactions with the message; may be null if none
    , unread_reactions            :: Maybe [UnreadReaction.UnreadReaction]                 -- ^ Information about unread reactions added to the message
    , fact_check                  :: Maybe FactCheck.FactCheck                             -- ^ Information about the fact-check added to the message; may be null if none
    , suggested_post_info         :: Maybe SuggestedPostInfo.SuggestedPostInfo             -- ^ Information about the suggested post; may be null if the message isn't a suggested post
    , reply_to                    :: Maybe MessageReplyTo.MessageReplyTo                   -- ^ Information about the message or the story this message is replying to; may be null if none
    , topic_id                    :: Maybe MessageTopic.MessageTopic                       -- ^ Identifier of the topic within the chat to which the message belongs; may be null if none; may change when the chat is converted to a forum or back
    , self_destruct_type          :: Maybe MessageSelfDestructType.MessageSelfDestructType -- ^ The message's self-destruct type; may be null if none
    , self_destruct_in            :: Maybe Double                                          -- ^ Time left before the message self-destruct timer expires, in seconds; 0 if self-destruction isn't scheduled yet
    , auto_delete_in              :: Maybe Double                                          -- ^ Time left before the message will be automatically deleted by the message_auto_delete_time setting of the chat, in seconds; 0 if never
    , via_bot_user_id             :: Maybe Int                                             -- ^ If non-zero, the user identifier of the inline bot through which this message was sent
    , guest_bot_caller_id         :: Maybe MessageSender.MessageSender                     -- ^ The identifier of the user or chat that used a guest bot to send the message; may be null if none
    , sender_business_bot_user_id :: Maybe Int                                             -- ^ If non-zero, the user identifier of the business bot that sent this message
    , sender_boost_count          :: Maybe Int                                             -- ^ Number of times the sender of the message boosted the supergroup at the time the message was sent; 0 if none or unknown. For messages sent by the current user, supergroupFullInfo.my_boost_count must be used instead
    , sender_tag                  :: Maybe T.Text                                          -- ^ Tag of the sender of the message in the supergroup at the time the message was sent; may be empty if none or unknown. For messages sent in basic groups or by supergroup administrators, the current custom title or tag must be used instead
    , paid_message_star_count     :: Maybe Int                                             -- ^ The number of Telegram Stars the sender paid to send the message
    , author_signature            :: Maybe T.Text                                          -- ^ For channel posts and anonymous group messages, optional author signature
    , media_album_id              :: Maybe Int                                             -- ^ Unique identifier of an album this message belongs to; 0 if none. Only audios, documents, photos and videos can be grouped together in albums
    , effect_id                   :: Maybe Int                                             -- ^ Unique identifier of the effect added to the message; 0 if none
    , restriction_info            :: Maybe RestrictionInfo.RestrictionInfo                 -- ^ Information about the restrictions that must be applied to the message content; may be null if none
    , summary_language_code       :: Maybe T.Text                                          -- ^ IETF language tag of the message language in which it can be summarized; empty if a summary isn't available for the message
    , content                     :: Maybe MessageContent.MessageContent                   -- ^ Content of the message
    , ephemeral_content           :: Maybe EphemeralMessageContent.EphemeralMessageContent -- ^ Content of the message, which is visible only to the current user and must be shown instead of the regular content; may be null if none
    , reply_markup                :: Maybe ReplyMarkup.ReplyMarkup                         -- ^ Reply markup for the message; may be null if none
    , ephemeral_message_id        :: Maybe Int                                             -- ^ Unique identifier of the ephemeral message if the message is ephemeral; for bots only
    , chat_instance               :: Maybe Int                                             -- ^ Identifier that uniquely corresponds to the chat to which the message was sent; for bots only
    }
  deriving (Eq, Show)

instance I.ShortShow Message where
  shortShow Message
    { _id                         = _id_
    , sender_id                   = sender_id_
    , receiver_id                 = receiver_id_
    , chat_id                     = chat_id_
    , sending_state               = sending_state_
    , scheduling_state            = scheduling_state_
    , is_outgoing                 = is_outgoing_
    , is_pinned                   = is_pinned_
    , is_from_offline             = is_from_offline_
    , can_be_saved                = can_be_saved_
    , has_timestamped_media       = has_timestamped_media_
    , is_channel_post             = is_channel_post_
    , is_paid_star_suggested_post = is_paid_star_suggested_post_
    , is_paid_gram_suggested_post = is_paid_gram_suggested_post_
    , contains_unread_mention     = contains_unread_mention_
    , contains_unread_poll_votes  = contains_unread_poll_votes_
    , date                        = date_
    , edit_date                   = edit_date_
    , forward_info                = forward_info_
    , import_info                 = import_info_
    , interaction_info            = interaction_info_
    , unread_reactions            = unread_reactions_
    , fact_check                  = fact_check_
    , suggested_post_info         = suggested_post_info_
    , reply_to                    = reply_to_
    , topic_id                    = topic_id_
    , self_destruct_type          = self_destruct_type_
    , self_destruct_in            = self_destruct_in_
    , auto_delete_in              = auto_delete_in_
    , via_bot_user_id             = via_bot_user_id_
    , guest_bot_caller_id         = guest_bot_caller_id_
    , sender_business_bot_user_id = sender_business_bot_user_id_
    , sender_boost_count          = sender_boost_count_
    , sender_tag                  = sender_tag_
    , paid_message_star_count     = paid_message_star_count_
    , author_signature            = author_signature_
    , media_album_id              = media_album_id_
    , effect_id                   = effect_id_
    , restriction_info            = restriction_info_
    , summary_language_code       = summary_language_code_
    , content                     = content_
    , ephemeral_content           = ephemeral_content_
    , reply_markup                = reply_markup_
    , ephemeral_message_id        = ephemeral_message_id_
    , chat_instance               = chat_instance_
    }
      = "Message"
        ++ I.cc
        [ "_id"                         `I.p` _id_
        , "sender_id"                   `I.p` sender_id_
        , "receiver_id"                 `I.p` receiver_id_
        , "chat_id"                     `I.p` chat_id_
        , "sending_state"               `I.p` sending_state_
        , "scheduling_state"            `I.p` scheduling_state_
        , "is_outgoing"                 `I.p` is_outgoing_
        , "is_pinned"                   `I.p` is_pinned_
        , "is_from_offline"             `I.p` is_from_offline_
        , "can_be_saved"                `I.p` can_be_saved_
        , "has_timestamped_media"       `I.p` has_timestamped_media_
        , "is_channel_post"             `I.p` is_channel_post_
        , "is_paid_star_suggested_post" `I.p` is_paid_star_suggested_post_
        , "is_paid_gram_suggested_post" `I.p` is_paid_gram_suggested_post_
        , "contains_unread_mention"     `I.p` contains_unread_mention_
        , "contains_unread_poll_votes"  `I.p` contains_unread_poll_votes_
        , "date"                        `I.p` date_
        , "edit_date"                   `I.p` edit_date_
        , "forward_info"                `I.p` forward_info_
        , "import_info"                 `I.p` import_info_
        , "interaction_info"            `I.p` interaction_info_
        , "unread_reactions"            `I.p` unread_reactions_
        , "fact_check"                  `I.p` fact_check_
        , "suggested_post_info"         `I.p` suggested_post_info_
        , "reply_to"                    `I.p` reply_to_
        , "topic_id"                    `I.p` topic_id_
        , "self_destruct_type"          `I.p` self_destruct_type_
        , "self_destruct_in"            `I.p` self_destruct_in_
        , "auto_delete_in"              `I.p` auto_delete_in_
        , "via_bot_user_id"             `I.p` via_bot_user_id_
        , "guest_bot_caller_id"         `I.p` guest_bot_caller_id_
        , "sender_business_bot_user_id" `I.p` sender_business_bot_user_id_
        , "sender_boost_count"          `I.p` sender_boost_count_
        , "sender_tag"                  `I.p` sender_tag_
        , "paid_message_star_count"     `I.p` paid_message_star_count_
        , "author_signature"            `I.p` author_signature_
        , "media_album_id"              `I.p` media_album_id_
        , "effect_id"                   `I.p` effect_id_
        , "restriction_info"            `I.p` restriction_info_
        , "summary_language_code"       `I.p` summary_language_code_
        , "content"                     `I.p` content_
        , "ephemeral_content"           `I.p` ephemeral_content_
        , "reply_markup"                `I.p` reply_markup_
        , "ephemeral_message_id"        `I.p` ephemeral_message_id_
        , "chat_instance"               `I.p` chat_instance_
        ]

instance AT.FromJSON Message where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "message" -> parseMessage v
      _         -> mempty
    
    where
      parseMessage :: A.Value -> AT.Parser Message
      parseMessage = A.withObject "Message" $ \o -> do
        _id_                         <- o A..:?                       "id"
        sender_id_                   <- o A..:?                       "sender_id"
        receiver_id_                 <- o A..:?                       "receiver_id"
        chat_id_                     <- o A..:?                       "chat_id"
        sending_state_               <- o A..:?                       "sending_state"
        scheduling_state_            <- o A..:?                       "scheduling_state"
        is_outgoing_                 <- o A..:?                       "is_outgoing"
        is_pinned_                   <- o A..:?                       "is_pinned"
        is_from_offline_             <- o A..:?                       "is_from_offline"
        can_be_saved_                <- o A..:?                       "can_be_saved"
        has_timestamped_media_       <- o A..:?                       "has_timestamped_media"
        is_channel_post_             <- o A..:?                       "is_channel_post"
        is_paid_star_suggested_post_ <- o A..:?                       "is_paid_star_suggested_post"
        is_paid_gram_suggested_post_ <- o A..:?                       "is_paid_gram_suggested_post"
        contains_unread_mention_     <- o A..:?                       "contains_unread_mention"
        contains_unread_poll_votes_  <- o A..:?                       "contains_unread_poll_votes"
        date_                        <- o A..:?                       "date"
        edit_date_                   <- o A..:?                       "edit_date"
        forward_info_                <- o A..:?                       "forward_info"
        import_info_                 <- o A..:?                       "import_info"
        interaction_info_            <- o A..:?                       "interaction_info"
        unread_reactions_            <- o A..:?                       "unread_reactions"
        fact_check_                  <- o A..:?                       "fact_check"
        suggested_post_info_         <- o A..:?                       "suggested_post_info"
        reply_to_                    <- o A..:?                       "reply_to"
        topic_id_                    <- o A..:?                       "topic_id"
        self_destruct_type_          <- o A..:?                       "self_destruct_type"
        self_destruct_in_            <- o A..:?                       "self_destruct_in"
        auto_delete_in_              <- o A..:?                       "auto_delete_in"
        via_bot_user_id_             <- o A..:?                       "via_bot_user_id"
        guest_bot_caller_id_         <- o A..:?                       "guest_bot_caller_id"
        sender_business_bot_user_id_ <- o A..:?                       "sender_business_bot_user_id"
        sender_boost_count_          <- o A..:?                       "sender_boost_count"
        sender_tag_                  <- o A..:?                       "sender_tag"
        paid_message_star_count_     <- o A..:?                       "paid_message_star_count"
        author_signature_            <- o A..:?                       "author_signature"
        media_album_id_              <- fmap I.readInt64 <$> o A..:?  "media_album_id"
        effect_id_                   <- fmap I.readInt64 <$> o A..:?  "effect_id"
        restriction_info_            <- o A..:?                       "restriction_info"
        summary_language_code_       <- o A..:?                       "summary_language_code"
        content_                     <- o A..:?                       "content"
        ephemeral_content_           <- o A..:?                       "ephemeral_content"
        reply_markup_                <- o A..:?                       "reply_markup"
        ephemeral_message_id_        <- o A..:?                       "ephemeral_message_id"
        chat_instance_               <- fmap I.readInt64 <$> o A..:?  "chat_instance"
        pure $ Message
          { _id                         = _id_
          , sender_id                   = sender_id_
          , receiver_id                 = receiver_id_
          , chat_id                     = chat_id_
          , sending_state               = sending_state_
          , scheduling_state            = scheduling_state_
          , is_outgoing                 = is_outgoing_
          , is_pinned                   = is_pinned_
          , is_from_offline             = is_from_offline_
          , can_be_saved                = can_be_saved_
          , has_timestamped_media       = has_timestamped_media_
          , is_channel_post             = is_channel_post_
          , is_paid_star_suggested_post = is_paid_star_suggested_post_
          , is_paid_gram_suggested_post = is_paid_gram_suggested_post_
          , contains_unread_mention     = contains_unread_mention_
          , contains_unread_poll_votes  = contains_unread_poll_votes_
          , date                        = date_
          , edit_date                   = edit_date_
          , forward_info                = forward_info_
          , import_info                 = import_info_
          , interaction_info            = interaction_info_
          , unread_reactions            = unread_reactions_
          , fact_check                  = fact_check_
          , suggested_post_info         = suggested_post_info_
          , reply_to                    = reply_to_
          , topic_id                    = topic_id_
          , self_destruct_type          = self_destruct_type_
          , self_destruct_in            = self_destruct_in_
          , auto_delete_in              = auto_delete_in_
          , via_bot_user_id             = via_bot_user_id_
          , guest_bot_caller_id         = guest_bot_caller_id_
          , sender_business_bot_user_id = sender_business_bot_user_id_
          , sender_boost_count          = sender_boost_count_
          , sender_tag                  = sender_tag_
          , paid_message_star_count     = paid_message_star_count_
          , author_signature            = author_signature_
          , media_album_id              = media_album_id_
          , effect_id                   = effect_id_
          , restriction_info            = restriction_info_
          , summary_language_code       = summary_language_code_
          , content                     = content_
          , ephemeral_content           = ephemeral_content_
          , reply_markup                = reply_markup_
          , ephemeral_message_id        = ephemeral_message_id_
          , chat_instance               = chat_instance_
          }
  parseJSON _ = mempty

