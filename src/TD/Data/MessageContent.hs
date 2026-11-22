module TD.Data.MessageContent
  (MessageContent(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.FormattedText as FormattedText
import qualified TD.Data.LinkPreview as LinkPreview
import qualified TD.Data.LinkPreviewOptions as LinkPreviewOptions
import qualified TD.Data.RichMessage as RichMessage
import qualified TD.Data.Animation as Animation
import qualified TD.Data.Audio as Audio
import qualified TD.Data.Document as Document
import qualified TD.Data.PaidMedia as PaidMedia
import qualified TD.Data.Photo as Photo
import qualified TD.Data.Video as Video
import qualified TD.Data.Sticker as Sticker
import qualified TD.Data.AlternativeVideo as AlternativeVideo
import qualified TD.Data.VideoStoryboard as VideoStoryboard
import qualified TD.Data.VideoNote as VideoNote
import qualified TD.Data.VoiceNote as VoiceNote
import qualified TD.Data.LiveLocation as LiveLocation
import qualified TD.Data.Location as Location
import qualified TD.Data.Venue as Venue
import qualified TD.Data.Contact as Contact
import qualified TD.Data.AnimatedEmoji as AnimatedEmoji
import qualified Data.Text as T
import qualified TD.Data.DiceStickers as DiceStickers
import qualified TD.Data.Game as Game
import qualified TD.Data.Poll as Poll
import qualified TD.Data.PollMedia as PollMedia
import qualified TD.Data.Checklist as Checklist
import qualified TD.Data.ProductInfo as ProductInfo
import qualified TD.Data.CallDiscardReason as CallDiscardReason
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.ChatPhoto as ChatPhoto
import qualified TD.Data.ChatBackground as ChatBackground
import qualified TD.Data.ChatTheme as ChatTheme
import qualified TD.Data.ForumTopicIcon as ForumTopicIcon
import qualified TD.Data.Birthdate as Birthdate
import qualified Data.ByteString as BS
import qualified TD.Data.OrderInfo as OrderInfo
import qualified TD.Data.GiveawayParameters as GiveawayParameters
import qualified TD.Data.GiveawayPrize as GiveawayPrize
import qualified TD.Data.TonConnectRequestState as TonConnectRequestState
import qualified TD.Data.Gift as Gift
import qualified TD.Data.UpgradedGift as UpgradedGift
import qualified TD.Data.UpgradedGiftOrigin as UpgradedGiftOrigin
import qualified TD.Data.GiftPurchaseOfferState as GiftPurchaseOfferState
import qualified TD.Data.GiftResalePrice as GiftResalePrice
import qualified TD.Data.GiftOnChainPurchaseOfferState as GiftOnChainPurchaseOfferState
import qualified TD.Data.ChecklistTask as ChecklistTask
import qualified TD.Data.SuggestedPostPrice as SuggestedPostPrice
import qualified TD.Data.StarAmount as StarAmount
import qualified TD.Data.SuggestedPostRefundReason as SuggestedPostRefundReason
import qualified TD.Data.SharedUser as SharedUser
import qualified TD.Data.SharedChat as SharedChat
import qualified TD.Data.BotWriteAccessAllowReason as BotWriteAccessAllowReason
import qualified TD.Data.PassportElementType as PassportElementType
import qualified TD.Data.EncryptedPassportElement as EncryptedPassportElement
import qualified TD.Data.EncryptedCredentials as EncryptedCredentials

-- | Contains the content of a message
data MessageContent
  = MessageText -- ^ A text message
    { text                 :: Maybe FormattedText.FormattedText           -- ^ Text of the message
    , link_preview         :: Maybe LinkPreview.LinkPreview               -- ^ A link preview attached to the message; may be null
    , link_preview_options :: Maybe LinkPreviewOptions.LinkPreviewOptions -- ^ Options that were used for generation of the link preview; may be null if default options were used
    }
  | MessageRichMessage -- ^ A rich message; the message can have multiple media of the same type, all of which must be shown in the corresponding profile tab
    { message :: Maybe RichMessage.RichMessage -- ^ The rich message
    }
  | MessageAnimation -- ^ An animation message (GIF-style).
    { animation                :: Maybe Animation.Animation         -- ^ The animation description
    , caption                  :: Maybe FormattedText.FormattedText -- ^ Animation caption
    , show_caption_above_media :: Maybe Bool                        -- ^ True, if the caption must be shown above the animation; otherwise, the caption must be shown below the animation
    , has_spoiler              :: Maybe Bool                        -- ^ True, if the animation preview must be covered by a spoiler animation
    , is_secret                :: Maybe Bool                        -- ^ True, if the animation thumbnail must be blurred and the animation must be shown only while tapped
    }
  | MessageAudio -- ^ An audio message
    { audio   :: Maybe Audio.Audio                 -- ^ The audio description
    , caption :: Maybe FormattedText.FormattedText -- ^ Audio caption
    }
  | MessageDocument -- ^ A document message (general file)
    { document :: Maybe Document.Document           -- ^ The document description
    , caption  :: Maybe FormattedText.FormattedText -- ^ Document caption
    }
  | MessagePaidMedia -- ^ A message with paid media
    { star_count               :: Maybe Int                         -- ^ Number of Telegram Stars needed to buy access to the media in the message
    , media                    :: Maybe [PaidMedia.PaidMedia]       -- ^ Information about the media
    , caption                  :: Maybe FormattedText.FormattedText -- ^ Media caption
    , show_caption_above_media :: Maybe Bool                        -- ^ True, if the caption must be shown above the media; otherwise, the caption must be shown below the media
    }
  | MessagePhoto -- ^ A photo message
    { photo                    :: Maybe Photo.Photo                 -- ^ The photo
    , video                    :: Maybe Video.Video                 -- ^ The video representing the live photo; may be null if the photo is static
    , caption                  :: Maybe FormattedText.FormattedText -- ^ Photo caption
    , show_caption_above_media :: Maybe Bool                        -- ^ True, if the caption must be shown above the photo; otherwise, the caption must be shown below the photo
    , has_spoiler              :: Maybe Bool                        -- ^ True, if the photo preview must be covered by a spoiler animation
    , is_secret                :: Maybe Bool                        -- ^ True, if the photo must be blurred and must be shown only while tapped
    }
  | MessageSticker -- ^ A sticker message
    { sticker    :: Maybe Sticker.Sticker -- ^ The sticker description
    , is_premium :: Maybe Bool            -- ^ True, if the premium animation of the sticker must be played
    }
  | MessageVideo -- ^ A video message
    { video                    :: Maybe Video.Video                         -- ^ The video description
    , alternative_videos       :: Maybe [AlternativeVideo.AlternativeVideo] -- ^ Alternative qualities of the video
    , storyboards              :: Maybe [VideoStoryboard.VideoStoryboard]   -- ^ Available storyboards for the video
    , cover                    :: Maybe Photo.Photo                         -- ^ Cover of the video; may be null if none
    , start_timestamp          :: Maybe Int                                 -- ^ Timestamp from which the video playing must start, in seconds
    , caption                  :: Maybe FormattedText.FormattedText         -- ^ Video caption
    , show_caption_above_media :: Maybe Bool                                -- ^ True, if the caption must be shown above the video; otherwise, the caption must be shown below the video
    , has_spoiler              :: Maybe Bool                                -- ^ True, if the video preview must be covered by a spoiler animation
    , is_secret                :: Maybe Bool                                -- ^ True, if the video thumbnail must be blurred and the video must be shown only while tapped
    }
  | MessageVideoNote -- ^ A video note message
    { video_note :: Maybe VideoNote.VideoNote -- ^ The video note description
    , is_viewed  :: Maybe Bool                -- ^ True, if at least one of the recipients has viewed the video note
    , is_secret  :: Maybe Bool                -- ^ True, if the video note thumbnail must be blurred and the video note must be shown only while tapped
    }
  | MessageVoiceNote -- ^ A voice note message
    { voice_note  :: Maybe VoiceNote.VoiceNote         -- ^ The voice note description
    , caption     :: Maybe FormattedText.FormattedText -- ^ Voice note caption
    , is_listened :: Maybe Bool                        -- ^ True, if at least one of the recipients has listened to the voice note
    }
  | MessageExpiredPhoto -- ^ A self-destructed photo message
  | MessageExpiredVideo -- ^ A self-destructed video message
  | MessageExpiredVideoNote -- ^ A self-destructed video note message
  | MessageExpiredVoiceNote -- ^ A self-destructed voice note message
  | MessageLiveLocation -- ^ A message with a live location
    { location   :: Maybe LiveLocation.LiveLocation -- ^ The current location
    , expires_in :: Maybe Int                       -- ^ Remaining time for which the location can be updated, in seconds. If 0, then the location can't be updated anymore. The update updateMessageContent is not sent when this field changes
    }
  | MessageLocation -- ^ A message with a location
    { _location :: Maybe Location.Location -- ^ The location
    }
  | MessageVenue -- ^ A message with information about a venue
    { venue :: Maybe Venue.Venue -- ^ The venue description
    }
  | MessageContact -- ^ A message with a user contact
    { contact :: Maybe Contact.Contact -- ^ The contact description
    }
  | MessageAnimatedEmoji -- ^ A message with an animated emoji
    { animated_emoji :: Maybe AnimatedEmoji.AnimatedEmoji -- ^ The animated emoji
    , emoji          :: Maybe T.Text                      -- ^ The corresponding emoji
    }
  | MessageDice -- ^ A dice message. The dice value is randomly generated by the server
    { initial_state                  :: Maybe DiceStickers.DiceStickers -- ^ The animated stickers with the initial dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
    , final_state                    :: Maybe DiceStickers.DiceStickers -- ^ The animated stickers with the final dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
    , emoji                          :: Maybe T.Text                    -- ^ Emoji on which the dice throw animation is based
    , value                          :: Maybe Int                       -- ^ The dice value. If the value is 0, then the dice don't have a final state yet
    , success_animation_frame_number :: Maybe Int                       -- ^ Number of the frame after which a success animation like a shower of confetti needs to be shown on updateMessageSendSucceeded
    }
  | MessageGame -- ^ A message with a game
    { game :: Maybe Game.Game -- ^ The game description
    }
  | MessagePoll -- ^ A message with a poll
    { poll           :: Maybe Poll.Poll                   -- ^ Information about the poll
    , description    :: Maybe FormattedText.FormattedText -- ^ Description of the poll
    , _media         :: Maybe PollMedia.PollMedia         -- ^ Media attached to the poll; may be null if none. If present, currently, can only be of the types pollMediaAnimation, pollMediaAudio, pollMediaDocument, pollMediaLocation, pollMediaPhoto, pollMediaVenue, or pollMediaVideo
    , can_add_option :: Maybe Bool                        -- ^ True, if an option can be added to the poll using addPollOption
    }
  | MessageStakeDice -- ^ A stake dice message. The dice value is randomly generated by the server
    { initial_state     :: Maybe DiceStickers.DiceStickers -- ^ The animated stickers with the initial dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
    , final_state       :: Maybe DiceStickers.DiceStickers -- ^ The animated stickers with the final dice animation; may be null if unknown. The update updateMessageContent will be sent when the sticker becomes known
    , value             :: Maybe Int                       -- ^ The dice value. If the value is 0, then the dice don't have a final state yet
    , stake_gram_amount :: Maybe Int                       -- ^ The TON Gram amount that was staked, in the smallest units of the currency
    , prize_gram_amount :: Maybe Int                       -- ^ The TON Gram amount that was gained from the roll, in the smallest units of the currency; -1 if the dice don't have a final state yet
    }
  | MessageStory -- ^ A message with a forwarded story
    { story_poster_chat_id :: Maybe Int  -- ^ Identifier of the chat that posted the story
    , story_id             :: Maybe Int  -- ^ Story identifier
    , via_mention          :: Maybe Bool -- ^ True, if the story was automatically forwarded because of a mention of the user
    }
  | MessageWidget -- ^ A message with an HTML widget
    { width                       :: Maybe Int                         -- ^ Width of the widget; 0 if the widget must occupy the whole width of the message bubble
    , height                      :: Maybe Int                         -- ^ Height of the widget; 0 if the height of the widget isn't fixed
    , html                        :: Maybe T.Text                      -- ^ HTML code of the widget
    , public_data                 :: Maybe T.Text                      -- ^ Public data of the widget
    , chat_data                   :: Maybe T.Text                      -- ^ Data of the widget that is specific to the chat
    , widget_id                   :: Maybe Int                         -- ^ Identifier of the shared widget; 0 if the widget isn't shared
    , caption                     :: Maybe FormattedText.FormattedText -- ^ Widget caption
    , show_caption_above_media    :: Maybe Bool                        -- ^ True, if the caption must be shown above the widget; otherwise, the caption must be shown below the widget
    , is_copy                     :: Maybe Bool                        -- ^ True, if the message is a copy of the widget
    , can_send_queries            :: Maybe Bool                        -- ^ True, if the widget can send queries to the bot
    , can_send_background_queries :: Maybe Bool                        -- ^ True, if the widget can send queries to the bot in the background
    }
  | MessageChecklist -- ^ A message with a checklist
    { list :: Maybe Checklist.Checklist -- ^ The checklist description
    }
  | MessageInvoice -- ^ A message with an invoice from a bot. Use getInternalLink with internalLinkTypeBotStart to share the invoice
    { product_info          :: Maybe ProductInfo.ProductInfo     -- ^ Information about the product
    , currency              :: Maybe T.Text                      -- ^ Currency for the product price
    , total_amount          :: Maybe Int                         -- ^ Product total price in the smallest units of the currency
    , start_parameter       :: Maybe T.Text                      -- ^ Unique invoice bot start_parameter to be passed to getInternalLink
    , is_test               :: Maybe Bool                        -- ^ True, if the invoice is a test invoice
    , need_shipping_address :: Maybe Bool                        -- ^ True, if the shipping address must be specified
    , receipt_message_id    :: Maybe Int                         -- ^ The identifier of the message with the receipt, after the product has been purchased
    , paid_media            :: Maybe PaidMedia.PaidMedia         -- ^ Extended media attached to the invoice; may be null if none
    , paid_media_caption    :: Maybe FormattedText.FormattedText -- ^ Extended media caption; may be null if none
    }
  | MessageCall -- ^ A message with information about an ended call
    { unique_id      :: Maybe Int                                 -- ^ Persistent unique call identifier; 0 for calls from other devices, which can't be passed as inputCallFromMessage
    , is_video       :: Maybe Bool                                -- ^ True, if the call was a video call
    , discard_reason :: Maybe CallDiscardReason.CallDiscardReason -- ^ Reason why the call was discarded
    , duration       :: Maybe Int                                 -- ^ Call duration, in seconds
    }
  | MessageGroupCall -- ^ A message with information about a group call not bound to a chat. If the message is incoming, the call isn't active, isn't missed, and has no duration, and getOption("can_accept_calls") is true, then the incoming call screen must be shown to the user. Use getGroupCallParticipants to show current group call participants on the screen. Use joinGroupCall to accept the call or declineGroupCallInvitation to decline it. If the call becomes active or missed, then the call screen must be hidden
    { unique_id             :: Maybe Int                           -- ^ Persistent unique group call identifier
    , is_active             :: Maybe Bool                          -- ^ True, if the call is active, i.e., the called user joined the call
    , was_missed            :: Maybe Bool                          -- ^ True, if the called user missed or declined the call
    , is_video              :: Maybe Bool                          -- ^ True, if the call is a video call
    , duration              :: Maybe Int                           -- ^ Call duration, in seconds; for left calls only
    , other_participant_ids :: Maybe [MessageSender.MessageSender] -- ^ Identifiers of some other call participants
    }
  | MessageVideoChatScheduled -- ^ A new video chat was scheduled
    { group_call_id :: Maybe Int -- ^ Identifier of the video chat. The video chat can be received through the method getGroupCall
    , start_date    :: Maybe Int -- ^ Point in time (Unix timestamp) when the group call is expected to be started by an administrator
    }
  | MessageVideoChatStarted -- ^ A newly created video chat
    { group_call_id :: Maybe Int -- ^ Identifier of the video chat. The video chat can be received through the method getGroupCall
    }
  | MessageVideoChatEnded -- ^ A message with information about an ended video chat
    { duration :: Maybe Int -- ^ Call duration, in seconds
    }
  | MessageInviteVideoChatParticipants -- ^ A message with information about an invitation to a video chat
    { group_call_id :: Maybe Int   -- ^ Identifier of the video chat. The video chat can be received through the method getGroupCall
    , user_ids      :: Maybe [Int] -- ^ Invited user identifiers
    }
  | MessagePollOptionAdded -- ^ A message with information about an added poll option
    { poll_message_id :: Maybe Int                         -- ^ Identifier of the message with the poll; can be an identifier of a deleted message or 0
    , option_id       :: Maybe T.Text                      -- ^ Identifier of the added option in the poll
    , text            :: Maybe FormattedText.FormattedText -- ^ Text of the option; 1-100 characters; may contain only custom emoji entities
    }
  | MessagePollOptionDeleted -- ^ A message with information about a deleted poll option
    { poll_message_id :: Maybe Int                         -- ^ Identifier of the message with the poll; can be an identifier of a deleted message or 0
    , option_id       :: Maybe T.Text                      -- ^ Identifier of the deleted option in the poll
    , text            :: Maybe FormattedText.FormattedText -- ^ Text of the option; 1-100 characters; may contain only custom emoji entities
    }
  | MessageBasicGroupChatCreate -- ^ A newly created basic group
    { title           :: Maybe T.Text -- ^ Title of the basic group
    , member_user_ids :: Maybe [Int]  -- ^ User identifiers of members in the basic group
    }
  | MessageSupergroupChatCreate -- ^ A newly created supergroup or channel
    { title :: Maybe T.Text -- ^ Title of the supergroup or channel
    }
  | MessageChatChangeTitle -- ^ An updated chat title
    { title :: Maybe T.Text -- ^ New chat title
    }
  | MessageChatChangePhoto -- ^ An updated chat photo
    { _photo :: Maybe ChatPhoto.ChatPhoto -- ^ New chat photo
    }
  | MessageChatDeletePhoto -- ^ A deleted chat photo
  | MessageChatOwnerLeft -- ^ The owner of the chat has left
    { new_owner_user_id :: Maybe Int -- ^ Identifier of the user who will become the new owner of the chat if the previous owner doesn't return; 0 if none
    }
  | MessageChatOwnerChanged -- ^ The owner of the chat has changed
    { new_owner_user_id :: Maybe Int -- ^ Identifier of the user who is the new owner of the chat
    }
  | MessageChatHasProtectedContentToggled -- ^ The chat has_protected_content setting was changed or a request to change it was rejected
    { request_message_id        :: Maybe Int  -- ^ Identifier of the message with the request to change the setting; can be an identifier of a deleted message or 0
    , old_has_protected_content :: Maybe Bool -- ^ Previous value of the setting
    , new_has_protected_content :: Maybe Bool -- ^ New value of the setting
    }
  | MessageChatHasProtectedContentDisableRequested -- ^ The chat has_protected_content setting was requested to be disabled
    { is_expired :: Maybe Bool -- ^ True, if the request has expired
    }
  | MessageChatAddMembers -- ^ New chat members were added
    { member_user_ids :: Maybe [Int] -- ^ User identifiers of the new members
    }
  | MessageChatJoinByLink -- ^ A new member joined the chat via an invite link
  | MessageChatJoinByRequest -- ^ A new member was accepted to the chat by an administrator
  | MessageChatJoinFromCommunity -- ^ A new member joined the chat from a community
    { community_id :: Maybe Int -- ^ Identifier of the community from which the user joined the chat
    }
  | MessageChatDeleteMember -- ^ A chat member was deleted
    { user_id :: Maybe Int -- ^ User identifier of the deleted chat member
    }
  | MessageChatAddedToCommunity -- ^ The chat was added to a community
    { community_id :: Maybe Int -- ^ Identifier of the community to which the chat was added
    }
  | MessageChatRemovedFromCommunity -- ^ The chat was removed from a community
  | MessageChatUpgradeTo -- ^ A basic group was upgraded to a supergroup and was deactivated as a result
    { supergroup_id :: Maybe Int -- ^ Identifier of the supergroup to which the basic group was upgraded
    }
  | MessageChatUpgradeFrom -- ^ A supergroup has been created from a basic group
    { title          :: Maybe T.Text -- ^ Title of the newly created supergroup
    , basic_group_id :: Maybe Int    -- ^ The identifier of the original basic group
    }
  | MessagePinMessage -- ^ A message has been pinned
    { message_id :: Maybe Int -- ^ Identifier of the pinned message; can be an identifier of a deleted message or 0
    }
  | MessageScreenshotTaken -- ^ A screenshot of a message in the chat has been taken
  | MessageChatSetBackground -- ^ A new background was set in the chat
    { old_background_message_id :: Maybe Int                           -- ^ Identifier of the message with a previously set same background; 0 if none. Can be an identifier of a deleted message
    , background                :: Maybe ChatBackground.ChatBackground -- ^ The new background
    , only_for_self             :: Maybe Bool                          -- ^ True, if the background was set only for self
    }
  | MessageChatSetTheme -- ^ A theme in the chat has been changed
    { theme :: Maybe ChatTheme.ChatTheme -- ^ New theme for the chat; may be null if the chat theme was reset to the default one
    }
  | MessageChatSetMessageAutoDeleteTime -- ^ The auto-delete or self-destruct timer for messages in the chat has been changed
    { message_auto_delete_time :: Maybe Int -- ^ New value of the auto-delete or self-destruct time, in seconds; 0 if disabled
    , from_user_id             :: Maybe Int -- ^ If not 0, the identifier of the user whose default setting was automatically applied
    }
  | MessageChatBoost -- ^ The chat was boosted by the sender of the message
    { boost_count :: Maybe Int -- ^ Number of times the chat was boosted
    }
  | MessageForumTopicCreated -- ^ A forum topic has been created
    { name             :: Maybe T.Text                        -- ^ Name of the topic
    , is_name_implicit :: Maybe Bool                          -- ^ True, if the name of the topic wasn't added explicitly
    , icon             :: Maybe ForumTopicIcon.ForumTopicIcon -- ^ Icon of the topic
    }
  | MessageForumTopicEdited -- ^ A forum topic has been edited
    { name                      :: Maybe T.Text -- ^ If non-empty, the new name of the topic
    , edit_icon_custom_emoji_id :: Maybe Bool   -- ^ True, if icon's custom_emoji_id is changed
    , icon_custom_emoji_id      :: Maybe Int    -- ^ New unique identifier of the custom emoji shown on the topic icon; 0 if none. Must be ignored if edit_icon_custom_emoji_id is false
    }
  | MessageForumTopicIsClosedToggled -- ^ A forum topic has been closed or opened
    { is_closed :: Maybe Bool -- ^ True, if the topic was closed; otherwise, the topic was reopened
    }
  | MessageForumTopicIsHiddenToggled -- ^ The General forum topic has been hidden or unhidden
    { is_hidden :: Maybe Bool -- ^ True, if the topic was hidden; otherwise, the topic was unhidden
    }
  | MessageSuggestProfilePhoto -- ^ A profile photo was suggested to a user in a private chat
    { _photo :: Maybe ChatPhoto.ChatPhoto -- ^ The suggested chat photo. Use the method setProfilePhoto with inputChatPhotoPrevious to apply the photo
    }
  | MessageSuggestBirthdate -- ^ A birthdate was suggested to be set
    { birthdate :: Maybe Birthdate.Birthdate -- ^ The suggested birthdate. Use the method setBirthdate to apply the birthdate
    }
  | MessageCustomServiceAction -- ^ A non-standard action has happened in the chat
    { _text :: Maybe T.Text -- ^ Message text to be shown in the chat
    }
  | MessageGameScore -- ^ A new high score was achieved in a game
    { game_message_id :: Maybe Int -- ^ Identifier of the message with the game; can be an identifier of a deleted message
    , game_id         :: Maybe Int -- ^ Identifier of the game; may be different from the games presented in the message with the game
    , score           :: Maybe Int -- ^ New score
    }
  | MessageManagedBotCreated -- ^ A bot managed by another bot was created by the user
    { bot_user_id         :: Maybe Int -- ^ User identifier of the created bot
    , manager_bot_user_id :: Maybe Int -- ^ Identifier of the bot that will manage the new bot
    }
  | MessageBotInvite -- ^ A user was invited to the private chat with a bot by the owner of the bot
    { inviter_user_id :: Maybe Int -- ^ Identifier of the user who sent the invitation
    }
  | MessagePaymentSuccessful -- ^ A payment has been sent to a bot or a business account
    { invoice_chat_id         :: Maybe Int    -- ^ Identifier of the chat containing the corresponding invoice message
    , invoice_message_id      :: Maybe Int    -- ^ Identifier of the message with the corresponding invoice; may be 0 or an identifier of a deleted message
    , currency                :: Maybe T.Text -- ^ Currency for the price of the product
    , total_amount            :: Maybe Int    -- ^ Total price for the product, in the smallest units of the currency
    , subscription_until_date :: Maybe Int    -- ^ Point in time (Unix timestamp) when the subscription will expire; 0 if unknown or the payment isn't recurring
    , is_recurring            :: Maybe Bool   -- ^ True, if this is a recurring payment
    , is_first_recurring      :: Maybe Bool   -- ^ True, if this is the first recurring payment
    , invoice_name            :: Maybe T.Text -- ^ Name of the invoice; may be empty if unknown
    }
  | MessagePaymentSuccessfulBot -- ^ A payment has been received by the bot or the business account
    { currency                   :: Maybe T.Text              -- ^ Currency for the price of the product
    , total_amount               :: Maybe Int                 -- ^ Total price for the product, in the smallest units of the currency
    , subscription_until_date    :: Maybe Int                 -- ^ Point in time (Unix timestamp) when the subscription will expire; 0 if unknown or the payment isn't recurring
    , is_recurring               :: Maybe Bool                -- ^ True, if this is a recurring payment
    , is_first_recurring         :: Maybe Bool                -- ^ True, if this is the first recurring payment
    , invoice_payload            :: Maybe BS.ByteString       -- ^ Invoice payload
    , shipping_option_id         :: Maybe T.Text              -- ^ Identifier of the shipping option chosen by the user; may be empty if not applicable; for bots only
    , order_info                 :: Maybe OrderInfo.OrderInfo -- ^ Information about the order; may be null; for bots only
    , telegram_payment_charge_id :: Maybe T.Text              -- ^ Telegram payment identifier
    , provider_payment_charge_id :: Maybe T.Text              -- ^ Provider payment identifier
    }
  | MessagePaymentRefunded -- ^ A payment has been refunded
    { owner_id                   :: Maybe MessageSender.MessageSender -- ^ Identifier of the previous owner of the Telegram Stars that refunds them
    , currency                   :: Maybe T.Text                      -- ^ Currency for the price of the product
    , total_amount               :: Maybe Int                         -- ^ Total price for the product, in the smallest units of the currency
    , invoice_payload            :: Maybe BS.ByteString               -- ^ Invoice payload; only for bots
    , telegram_payment_charge_id :: Maybe T.Text                      -- ^ Telegram payment identifier
    , provider_payment_charge_id :: Maybe T.Text                      -- ^ Provider payment identifier
    }
  | MessageGiftedPremium -- ^ Telegram Premium was gifted to a user
    { gifter_user_id        :: Maybe Int                         -- ^ The identifier of a user who gifted Telegram Premium; 0 if the gift was anonymous or is outgoing
    , receiver_user_id      :: Maybe Int                         -- ^ The identifier of a user who received Telegram Premium; 0 if the gift is incoming
    , text                  :: Maybe FormattedText.FormattedText -- ^ Message added to the gifted Telegram Premium by the sender
    , currency              :: Maybe T.Text                      -- ^ Currency for the paid amount
    , amount                :: Maybe Int                         -- ^ The paid amount, in the smallest units of the currency
    , cryptocurrency        :: Maybe T.Text                      -- ^ Cryptocurrency used to pay for the gift; may be empty if none
    , cryptocurrency_amount :: Maybe Int                         -- ^ The paid amount, in the smallest units of the cryptocurrency; 0 if none
    , month_count           :: Maybe Int                         -- ^ Number of months the Telegram Premium subscription will be active after code activation; 0 if the number of months isn't an integer
    , day_count             :: Maybe Int                         -- ^ Number of days the Telegram Premium subscription will be active
    , sticker               :: Maybe Sticker.Sticker             -- ^ A sticker to be shown in the message; may be null if unknown
    }
  | MessagePremiumGiftCode -- ^ A Telegram Premium gift code was created for the user
    { creator_id            :: Maybe MessageSender.MessageSender -- ^ Identifier of a chat or a user who created the gift code; may be null if unknown
    , text                  :: Maybe FormattedText.FormattedText -- ^ Message added to the gift
    , is_from_giveaway      :: Maybe Bool                        -- ^ True, if the gift code was created for a giveaway
    , is_unclaimed          :: Maybe Bool                        -- ^ True, if the winner for the corresponding Telegram Premium subscription wasn't chosen
    , currency              :: Maybe T.Text                      -- ^ Currency for the paid amount; empty if unknown
    , amount                :: Maybe Int                         -- ^ The paid amount, in the smallest units of the currency; 0 if unknown
    , cryptocurrency        :: Maybe T.Text                      -- ^ Cryptocurrency used to pay for the gift; may be empty if none or unknown
    , cryptocurrency_amount :: Maybe Int                         -- ^ The paid amount, in the smallest units of the cryptocurrency; 0 if unknown
    , month_count           :: Maybe Int                         -- ^ Number of months the Telegram Premium subscription will be active after code activation; 0 if the number of months isn't an integer
    , day_count             :: Maybe Int                         -- ^ Number of days the Telegram Premium subscription will be active after code activation
    , sticker               :: Maybe Sticker.Sticker             -- ^ A sticker to be shown in the message; may be null if unknown
    , code                  :: Maybe T.Text                      -- ^ The gift code
    }
  | MessageGiveawayCreated -- ^ A giveaway was created for the chat. Use telegramPaymentPurposePremiumGiveaway, storePaymentPurposePremiumGiveaway, telegramPaymentPurposeStarGiveaway, or storePaymentPurposeStarGiveaway to create a giveaway
    { star_count :: Maybe Int -- ^ Number of Telegram Stars that will be shared by winners of the giveaway; 0 for Telegram Premium giveaways
    }
  | MessageGiveaway -- ^ A giveaway
    { parameters   :: Maybe GiveawayParameters.GiveawayParameters -- ^ Giveaway parameters
    , winner_count :: Maybe Int                                   -- ^ Number of users who will receive Telegram Premium subscription gift codes
    , prize        :: Maybe GiveawayPrize.GiveawayPrize           -- ^ Prize of the giveaway
    , sticker      :: Maybe Sticker.Sticker                       -- ^ A sticker to be shown in the message; may be null if unknown
    }
  | MessageGiveawayCompleted -- ^ A giveaway without public winners has been completed for the chat
    { giveaway_message_id   :: Maybe Int  -- ^ Identifier of the message with the giveaway; may be 0 or an identifier of a deleted message
    , winner_count          :: Maybe Int  -- ^ Number of winners in the giveaway
    , is_star_giveaway      :: Maybe Bool -- ^ True, if the giveaway is a Telegram Star giveaway
    , unclaimed_prize_count :: Maybe Int  -- ^ Number of undistributed prizes; for Telegram Premium giveaways only
    }
  | MessageGiveawayWinners -- ^ A giveaway with public winners has been completed for the chat
    { boosted_chat_id               :: Maybe Int                         -- ^ Identifier of the supergroup or channel chat that was automatically boosted by the winners of the giveaway
    , giveaway_message_id           :: Maybe Int                         -- ^ Identifier of the message with the giveaway in the boosted chat
    , additional_chat_count         :: Maybe Int                         -- ^ Number of other chats that participated in the giveaway
    , actual_winners_selection_date :: Maybe Int                         -- ^ Point in time (Unix timestamp) when the winners were selected. May be later than the winners selection date specified in the parameters of the giveaway
    , only_new_members              :: Maybe Bool                        -- ^ True, if only new members of the chats were eligible for the giveaway
    , was_refunded                  :: Maybe Bool                        -- ^ True, if the giveaway was canceled and was fully refunded
    , prize                         :: Maybe GiveawayPrize.GiveawayPrize -- ^ Prize of the giveaway
    , prize_description             :: Maybe T.Text                      -- ^ Additional description of the giveaway prize
    , winner_count                  :: Maybe Int                         -- ^ Total number of winners in the giveaway
    , winner_user_ids               :: Maybe [Int]                       -- ^ Up to 100 user identifiers of the winners of the giveaway
    , unclaimed_prize_count         :: Maybe Int                         -- ^ Number of undistributed prizes; for Telegram Premium giveaways only
    }
  | MessageGiftedStars -- ^ Telegram Stars were gifted to a user
    { gifter_user_id        :: Maybe Int             -- ^ The identifier of a user who gifted Telegram Stars; 0 if the gift was anonymous or is outgoing
    , receiver_user_id      :: Maybe Int             -- ^ The identifier of a user who received Telegram Stars; 0 if the gift is incoming
    , currency              :: Maybe T.Text          -- ^ Currency for the paid amount
    , amount                :: Maybe Int             -- ^ The paid amount, in the smallest units of the currency
    , cryptocurrency        :: Maybe T.Text          -- ^ Cryptocurrency used to pay for the gift; may be empty if none
    , cryptocurrency_amount :: Maybe Int             -- ^ The paid amount, in the smallest units of the cryptocurrency; 0 if none
    , star_count            :: Maybe Int             -- ^ Number of Telegram Stars that were gifted
    , transaction_id        :: Maybe T.Text          -- ^ Identifier of the transaction for Telegram Stars purchase; for the receiver only
    , sticker               :: Maybe Sticker.Sticker -- ^ A sticker to be shown in the message; may be null if unknown
    }
  | MessageGiftedGrams -- ^ TON Grams were gifted to a user
    { gifter_user_id   :: Maybe Int             -- ^ The identifier of a user who gifted Grams; 0 if the gift was anonymous or is outgoing
    , receiver_user_id :: Maybe Int             -- ^ The identifier of a user who received Grams; 0 if the gift is incoming
    , gram_amount      :: Maybe Int             -- ^ The received amount, in the smallest units of TON Grams
    , transaction_id   :: Maybe T.Text          -- ^ Identifier of the transaction for Gram credit; for the receiver only
    , sticker          :: Maybe Sticker.Sticker -- ^ A sticker to be shown in the message; may be null if unknown
    }
  | MessageGiveawayPrizeStars -- ^ Telegram Stars were received by the current user from a giveaway
    { star_count          :: Maybe Int             -- ^ Number of Telegram Stars that were received
    , transaction_id      :: Maybe T.Text          -- ^ Identifier of the transaction for Telegram Stars credit
    , boosted_chat_id     :: Maybe Int             -- ^ Identifier of the supergroup or channel chat that was automatically boosted by the winners of the giveaway
    , giveaway_message_id :: Maybe Int             -- ^ Identifier of the message with the giveaway in the boosted chat; may be 0 or an identifier of a deleted message
    , is_unclaimed        :: Maybe Bool            -- ^ True, if the corresponding winner wasn't chosen and the Telegram Stars were received by the owner of the boosted chat
    , sticker             :: Maybe Sticker.Sticker -- ^ A sticker to be shown in the message; may be null if unknown
    }
  | MessageTonWalletTransfer -- ^ Represents a transfer with the TON wallet of the current user
    { sender_user_id        :: Maybe Int    -- ^ Sender of the transfer; 0 if unknown
    , transaction_id        :: Maybe T.Text -- ^ Unique identifier of the transaction; may be empty if the transfer isn't sent yet. Use getTonWalletTransaction to get additional information about the transaction
    , peer_address          :: Maybe T.Text -- ^ Address on the TON blockchain of the transaction peer
    , _amount               :: Maybe Int    -- ^ The received amount, in the smallest units of TON Grams; negative for outgoing transactions
    , comment               :: Maybe T.Text -- ^ Comment added to the transaction
    , is_comment_encrypted  :: Maybe Bool   -- ^ True, if the comment is encrypted and must be decrypted using the receiver's or sender's private key
    , on_ramp_provider_name :: Maybe T.Text -- ^ Name of the on-ramp provider if the transfer is an on-ramp deposit; empty otherwise
    }
  | MessageTonConnectRequest -- ^ A request from a dApp was received through TON Connect
    { session_id :: Maybe Int                                           -- ^ Unique identifier of the TON Connect session
    , state      :: Maybe TonConnectRequestState.TonConnectRequestState -- ^ State of the request
    , dapp_name  :: Maybe T.Text                                        -- ^ Name of the dApp; may be empty if unknown
    , topic      :: Maybe T.Text                                        -- ^ Topic of the request; may be empty if none
    , trace_id   :: Maybe T.Text                                        -- ^ Identifier to trace the request; may be empty if none
    }
  | MessageGift -- ^ A regular gift was received or sent by the current user, or the current user was notified about a channel gift
    { gift                       :: Maybe Gift.Gift                   -- ^ The gift
    , sender_id                  :: Maybe MessageSender.MessageSender -- ^ Sender of the gift; may be null for outgoing messages about prepaid upgrade of gifts from unknown users
    , receiver_id                :: Maybe MessageSender.MessageSender -- ^ Receiver of the gift
    , received_gift_id           :: Maybe T.Text                      -- ^ Unique identifier of the received gift for the current user; only for the receiver of the gift
    , text                       :: Maybe FormattedText.FormattedText -- ^ Message added to the gift
    , unique_gift_number         :: Maybe Int                         -- ^ Unique number of the gift among gifts upgraded from the same gift after upgrade; 0 if yet unassigned
    , sell_star_count            :: Maybe Int                         -- ^ Number of Telegram Stars that can be claimed by the receiver instead of the regular gift within getOption("gift_sell_period") seconds from its sending; 0 if the gift can't be sold by the receiver
    , prepaid_upgrade_star_count :: Maybe Int                         -- ^ Number of Telegram Stars that were paid by the sender for the ability to upgrade the gift
    , is_upgrade_separate        :: Maybe Bool                        -- ^ True, if the upgrade was bought after the gift was sent. In this case, the prepaid upgrade cost must not be added to the gift cost
    , is_from_auction            :: Maybe Bool                        -- ^ True, if the message is a notification about a gift won at an auction
    , is_private                 :: Maybe Bool                        -- ^ True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
    , is_saved                   :: Maybe Bool                        -- ^ True, if the gift is displayed on the user's or the channel's profile page; only for the receiver of the gift
    , is_prepaid_upgrade         :: Maybe Bool                        -- ^ True, if the message is about prepaid upgrade of the gift by another user
    , can_be_upgraded            :: Maybe Bool                        -- ^ True, if the gift can be upgraded to a unique gift; only for the receiver of the gift
    , can_be_deleted             :: Maybe Bool                        -- ^ True, if the gift can be deleted using deleteGift; only for the receiver of the gift
    , was_converted              :: Maybe Bool                        -- ^ True, if the gift was converted to Telegram Stars; only for the receiver of the gift
    , was_upgraded               :: Maybe Bool                        -- ^ True, if the gift was upgraded to a unique gift
    , was_refunded               :: Maybe Bool                        -- ^ True, if the gift was refunded and isn't available anymore
    , upgraded_received_gift_id  :: Maybe T.Text                      -- ^ Identifier of the corresponding upgraded gift; may be empty if unknown. Use getReceivedGift to get information about the gift
    , prepaid_upgrade_hash       :: Maybe T.Text                      -- ^ If non-empty, then the user can pay for an upgrade of the gift using buyGiftUpgrade
    }
  | MessageUpgradedGift -- ^ An upgraded gift was received or sent by the current user, or the current user was notified about a channel gift
    { _gift                            :: Maybe UpgradedGift.UpgradedGift             -- ^ The gift
    , sender_id                        :: Maybe MessageSender.MessageSender           -- ^ Sender of the gift; may be null for anonymous gifts
    , receiver_id                      :: Maybe MessageSender.MessageSender           -- ^ Receiver of the gift
    , origin                           :: Maybe UpgradedGiftOrigin.UpgradedGiftOrigin -- ^ Origin of the upgraded gift
    , received_gift_id                 :: Maybe T.Text                                -- ^ Unique identifier of the received gift for the current user; only for the receiver of the gift
    , text                             :: Maybe FormattedText.FormattedText           -- ^ Message added to the gift
    , is_private                       :: Maybe Bool                                  -- ^ True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
    , is_saved                         :: Maybe Bool                                  -- ^ True, if the gift is displayed on the user's or the channel's profile page; only for the receiver of the gift
    , can_be_transferred               :: Maybe Bool                                  -- ^ True, if the gift can be transferred to another owner; only for the receiver of the gift
    , was_transferred                  :: Maybe Bool                                  -- ^ True, if the gift has already been transferred to another owner; only for the receiver of the gift
    , transfer_star_count              :: Maybe Int                                   -- ^ Number of Telegram Stars that must be paid to transfer the upgraded gift; only for the receiver of the gift
    , drop_original_details_star_count :: Maybe Int                                   -- ^ Number of Telegram Stars that must be paid to drop the original details of the upgraded gift; 0 if not available; only for the receiver of the gift
    , next_transfer_date               :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the gift can be transferred to another owner; can be in the past; 0 if the gift can be transferred immediately or transfer isn't possible; only for the receiver of the gift
    , next_resale_date                 :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the gift can be resold to another user; can be in the past; 0 if the gift can't be resold; only for the receiver of the gift
    , mint_date                        :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the gift can be minted as an NFT; can be in the past; 0 if the gift can't be minted; only for the receiver of the gift
    , craft_date                       :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the gift can be used to craft another gift; can be in the past; only for the receiver of the gift
    }
  | MessageRefundedUpgradedGift -- ^ A gift whose purchase, upgrade, or transfer was refunded
    { gift        :: Maybe Gift.Gift                             -- ^ The gift
    , sender_id   :: Maybe MessageSender.MessageSender           -- ^ Sender of the gift
    , receiver_id :: Maybe MessageSender.MessageSender           -- ^ Receiver of the gift
    , origin      :: Maybe UpgradedGiftOrigin.UpgradedGiftOrigin -- ^ Origin of the upgraded gift
    }
  | MessageUpgradedGiftPurchaseOffer -- ^ An offer to purchase an upgraded gift was sent or received
    { _gift           :: Maybe UpgradedGift.UpgradedGift                     -- ^ The gift
    , _state          :: Maybe GiftPurchaseOfferState.GiftPurchaseOfferState -- ^ State of the offer
    , price           :: Maybe GiftResalePrice.GiftResalePrice               -- ^ The proposed price
    , expiration_date :: Maybe Int                                           -- ^ Point in time (Unix timestamp) when the offer will expire or has expired
    }
  | MessageUpgradedGiftPurchaseOfferRejected -- ^ An offer to purchase a gift was rejected or expired
    { _gift            :: Maybe UpgradedGift.UpgradedGift       -- ^ The gift
    , price            :: Maybe GiftResalePrice.GiftResalePrice -- ^ The proposed price
    , offer_message_id :: Maybe Int                             -- ^ Identifier of the message with the purchase offer that was rejected or expired; may be 0 or an identifier of a deleted message
    , was_expired      :: Maybe Bool                            -- ^ True, if the offer has expired; otherwise, the offer was explicitly rejected
    }
  | MessageUpgradedGiftOnChainPurchaseOffer -- ^ An on-chain offer to purchase an upgraded gift was sent or received
    { _gift            :: Maybe UpgradedGift.UpgradedGift                                   -- ^ The gift
    , is_buyer         :: Maybe Bool                                                        -- ^ True, if the offer was sent by the current user; otherwise, the offer was received by the current user as the owner of the gift
    , __state          :: Maybe GiftOnChainPurchaseOfferState.GiftOnChainPurchaseOfferState -- ^ State of the offer
    , offer_address    :: Maybe T.Text                                                      -- ^ Address of the smart contract of the offer on the TON blockchain; can be used to match TON wallet transactions related to the offer
    , _gram_amount     :: Maybe Int                                                         -- ^ The price offered for the gift, in the smallest units of TON Grams; the owner of the gift receives the full price if the offer is accepted
    , fee_basis_points :: Maybe Int                                                         -- ^ The fee paid by the buyer in addition to the price, in basis points; 1 basis point is 0.01%
    , expiration_date  :: Maybe Int                                                         -- ^ Point in time (Unix timestamp) when the offer will expire or has expired
    , offer_message_id :: Maybe Int                                                         -- ^ Identifier of the message with the offer if this message was received after the offer has ended; otherwise, 0. May be an identifier of a deleted message
    }
  | MessagePaidMessagesRefunded -- ^ Paid messages were refunded
    { message_count :: Maybe Int -- ^ The number of refunded messages
    , star_count    :: Maybe Int -- ^ The number of refunded Telegram Stars
    }
  | MessagePaidMessagePriceChanged -- ^ A price for paid messages was changed in the supergroup chat
    { paid_message_star_count :: Maybe Int -- ^ The new number of Telegram Stars that must be paid by non-administrator users of the supergroup chat for each sent message
    }
  | MessageDirectMessagePriceChanged -- ^ A price for direct messages was changed in the channel chat
    { is_enabled              :: Maybe Bool -- ^ True, if the direct messages group was enabled for the channel; false otherwise
    , paid_message_star_count :: Maybe Int  -- ^ The new number of Telegram Stars that must be paid by non-administrator users of the channel chat for each message sent to the direct messages group; 0 if the direct messages group was disabled or the messages are free
    }
  | MessageUnpaidMessagesAllowedByLink -- ^ The sender of the message used the other user's link that allows sending unpaid messages to them
  | MessageChecklistTasksDone -- ^ Some tasks from a checklist were marked as done or not done
    { checklist_message_id        :: Maybe Int   -- ^ Identifier of the message with the checklist; may be 0 or an identifier of a deleted message
    , marked_as_done_task_ids     :: Maybe [Int] -- ^ Identifiers of tasks that were marked as done
    , marked_as_not_done_task_ids :: Maybe [Int] -- ^ Identifiers of tasks that were marked as not done
    }
  | MessageChecklistTasksAdded -- ^ Some tasks were added to a checklist
    { checklist_message_id :: Maybe Int                           -- ^ Identifier of the message with the checklist; may be 0 or an identifier of a deleted message
    , tasks                :: Maybe [ChecklistTask.ChecklistTask] -- ^ List of tasks added to the checklist
    }
  | MessageSuggestedPostApprovalFailed -- ^ Approval of the suggested post has failed because the user who proposed the post didn't have enough funds
    { suggested_post_message_id :: Maybe Int                                   -- ^ Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
    , _price                    :: Maybe SuggestedPostPrice.SuggestedPostPrice -- ^ Price of the suggested post
    }
  | MessageSuggestedPostApproved -- ^ A suggested post was approved
    { suggested_post_message_id :: Maybe Int                                   -- ^ Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
    , _price                    :: Maybe SuggestedPostPrice.SuggestedPostPrice -- ^ Price of the suggested post; may be null if the post is non-paid
    , send_date                 :: Maybe Int                                   -- ^ Point in time (Unix timestamp) when the post is expected to be published
    }
  | MessageSuggestedPostDeclined -- ^ A suggested post was declined
    { suggested_post_message_id :: Maybe Int    -- ^ Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
    , comment                   :: Maybe T.Text -- ^ Comment added by an administrator of the channel when the post was declined
    }
  | MessageSuggestedPostPaid -- ^ A suggested post was published for getOption("suggested_post_lifetime_min") seconds and payment for the post was received
    { suggested_post_message_id :: Maybe Int                   -- ^ Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
    , star_amount               :: Maybe StarAmount.StarAmount -- ^ The amount of received Telegram Stars
    , gram_amount               :: Maybe Int                   -- ^ The received amount, in the smallest units of TON Grams
    }
  | MessageSuggestedPostRefunded -- ^ A suggested post was refunded
    { suggested_post_message_id :: Maybe Int                                                 -- ^ Identifier of the message with the suggested post; may be 0 or an identifier of a deleted message
    , reason                    :: Maybe SuggestedPostRefundReason.SuggestedPostRefundReason -- ^ Reason for the refund
    }
  | MessageContactRegistered -- ^ A contact has registered with Telegram
  | MessageUsersShared -- ^ The current user shared users who were requested by the bot
    { users     :: Maybe [SharedUser.SharedUser] -- ^ The shared users
    , button_id :: Maybe Int                     -- ^ Identifier of the keyboard button with the request
    }
  | MessageChatShared -- ^ The current user shared a chat that was requested by the bot
    { chat      :: Maybe SharedChat.SharedChat -- ^ The shared chat
    , button_id :: Maybe Int                   -- ^ Identifier of the keyboard button with the request
    }
  | MessageBotWriteAccessAllowed -- ^ The user allowed the bot to send messages
    { _reason :: Maybe BotWriteAccessAllowReason.BotWriteAccessAllowReason -- ^ The reason why the bot was allowed to write messages
    }
  | MessageWebAppDataSent -- ^ Data from a Web App has been sent to a bot
    { button_text :: Maybe T.Text -- ^ Text of the keyboardButtonTypeWebApp button that opened the Web App
    }
  | MessageWebAppDataReceived -- ^ Data from a Web App has been received; for bots only
    { button_text :: Maybe T.Text -- ^ Text of the keyboardButtonTypeWebApp button that opened the Web App
    , _data       :: Maybe T.Text -- ^ The data
    }
  | MessagePassportDataSent -- ^ Telegram Passport data has been sent to a bot
    { types :: Maybe [PassportElementType.PassportElementType] -- ^ List of Telegram Passport element types sent
    }
  | MessagePassportDataReceived -- ^ Telegram Passport data has been received; for bots only
    { elements    :: Maybe [EncryptedPassportElement.EncryptedPassportElement] -- ^ List of received Telegram Passport elements
    , credentials :: Maybe EncryptedCredentials.EncryptedCredentials           -- ^ Encrypted data credentials
    }
  | MessageProximityAlertTriggered -- ^ A user in the chat came within the proximity alert range
    { traveler_id :: Maybe MessageSender.MessageSender -- ^ The identifier of a user or chat that triggered the proximity alert
    , watcher_id  :: Maybe MessageSender.MessageSender -- ^ The identifier of a user or chat that subscribed to the proximity alert
    , distance    :: Maybe Int                         -- ^ The distance between the users
    }
  | MessageUnsupported -- ^ Message content that is not supported in the current TDLib version
  deriving (Eq, Show)

instance I.ShortShow MessageContent where
  shortShow MessageText
    { text                 = text_
    , link_preview         = link_preview_
    , link_preview_options = link_preview_options_
    }
      = "MessageText"
        ++ I.cc
        [ "text"                 `I.p` text_
        , "link_preview"         `I.p` link_preview_
        , "link_preview_options" `I.p` link_preview_options_
        ]
  shortShow MessageRichMessage
    { message = message_
    }
      = "MessageRichMessage"
        ++ I.cc
        [ "message" `I.p` message_
        ]
  shortShow MessageAnimation
    { animation                = animation_
    , caption                  = caption_
    , show_caption_above_media = show_caption_above_media_
    , has_spoiler              = has_spoiler_
    , is_secret                = is_secret_
    }
      = "MessageAnimation"
        ++ I.cc
        [ "animation"                `I.p` animation_
        , "caption"                  `I.p` caption_
        , "show_caption_above_media" `I.p` show_caption_above_media_
        , "has_spoiler"              `I.p` has_spoiler_
        , "is_secret"                `I.p` is_secret_
        ]
  shortShow MessageAudio
    { audio   = audio_
    , caption = caption_
    }
      = "MessageAudio"
        ++ I.cc
        [ "audio"   `I.p` audio_
        , "caption" `I.p` caption_
        ]
  shortShow MessageDocument
    { document = document_
    , caption  = caption_
    }
      = "MessageDocument"
        ++ I.cc
        [ "document" `I.p` document_
        , "caption"  `I.p` caption_
        ]
  shortShow MessagePaidMedia
    { star_count               = star_count_
    , media                    = media_
    , caption                  = caption_
    , show_caption_above_media = show_caption_above_media_
    }
      = "MessagePaidMedia"
        ++ I.cc
        [ "star_count"               `I.p` star_count_
        , "media"                    `I.p` media_
        , "caption"                  `I.p` caption_
        , "show_caption_above_media" `I.p` show_caption_above_media_
        ]
  shortShow MessagePhoto
    { photo                    = photo_
    , video                    = video_
    , caption                  = caption_
    , show_caption_above_media = show_caption_above_media_
    , has_spoiler              = has_spoiler_
    , is_secret                = is_secret_
    }
      = "MessagePhoto"
        ++ I.cc
        [ "photo"                    `I.p` photo_
        , "video"                    `I.p` video_
        , "caption"                  `I.p` caption_
        , "show_caption_above_media" `I.p` show_caption_above_media_
        , "has_spoiler"              `I.p` has_spoiler_
        , "is_secret"                `I.p` is_secret_
        ]
  shortShow MessageSticker
    { sticker    = sticker_
    , is_premium = is_premium_
    }
      = "MessageSticker"
        ++ I.cc
        [ "sticker"    `I.p` sticker_
        , "is_premium" `I.p` is_premium_
        ]
  shortShow MessageVideo
    { video                    = video_
    , alternative_videos       = alternative_videos_
    , storyboards              = storyboards_
    , cover                    = cover_
    , start_timestamp          = start_timestamp_
    , caption                  = caption_
    , show_caption_above_media = show_caption_above_media_
    , has_spoiler              = has_spoiler_
    , is_secret                = is_secret_
    }
      = "MessageVideo"
        ++ I.cc
        [ "video"                    `I.p` video_
        , "alternative_videos"       `I.p` alternative_videos_
        , "storyboards"              `I.p` storyboards_
        , "cover"                    `I.p` cover_
        , "start_timestamp"          `I.p` start_timestamp_
        , "caption"                  `I.p` caption_
        , "show_caption_above_media" `I.p` show_caption_above_media_
        , "has_spoiler"              `I.p` has_spoiler_
        , "is_secret"                `I.p` is_secret_
        ]
  shortShow MessageVideoNote
    { video_note = video_note_
    , is_viewed  = is_viewed_
    , is_secret  = is_secret_
    }
      = "MessageVideoNote"
        ++ I.cc
        [ "video_note" `I.p` video_note_
        , "is_viewed"  `I.p` is_viewed_
        , "is_secret"  `I.p` is_secret_
        ]
  shortShow MessageVoiceNote
    { voice_note  = voice_note_
    , caption     = caption_
    , is_listened = is_listened_
    }
      = "MessageVoiceNote"
        ++ I.cc
        [ "voice_note"  `I.p` voice_note_
        , "caption"     `I.p` caption_
        , "is_listened" `I.p` is_listened_
        ]
  shortShow MessageExpiredPhoto
      = "MessageExpiredPhoto"
  shortShow MessageExpiredVideo
      = "MessageExpiredVideo"
  shortShow MessageExpiredVideoNote
      = "MessageExpiredVideoNote"
  shortShow MessageExpiredVoiceNote
      = "MessageExpiredVoiceNote"
  shortShow MessageLiveLocation
    { location   = location_
    , expires_in = expires_in_
    }
      = "MessageLiveLocation"
        ++ I.cc
        [ "location"   `I.p` location_
        , "expires_in" `I.p` expires_in_
        ]
  shortShow MessageLocation
    { _location = _location_
    }
      = "MessageLocation"
        ++ I.cc
        [ "_location" `I.p` _location_
        ]
  shortShow MessageVenue
    { venue = venue_
    }
      = "MessageVenue"
        ++ I.cc
        [ "venue" `I.p` venue_
        ]
  shortShow MessageContact
    { contact = contact_
    }
      = "MessageContact"
        ++ I.cc
        [ "contact" `I.p` contact_
        ]
  shortShow MessageAnimatedEmoji
    { animated_emoji = animated_emoji_
    , emoji          = emoji_
    }
      = "MessageAnimatedEmoji"
        ++ I.cc
        [ "animated_emoji" `I.p` animated_emoji_
        , "emoji"          `I.p` emoji_
        ]
  shortShow MessageDice
    { initial_state                  = initial_state_
    , final_state                    = final_state_
    , emoji                          = emoji_
    , value                          = value_
    , success_animation_frame_number = success_animation_frame_number_
    }
      = "MessageDice"
        ++ I.cc
        [ "initial_state"                  `I.p` initial_state_
        , "final_state"                    `I.p` final_state_
        , "emoji"                          `I.p` emoji_
        , "value"                          `I.p` value_
        , "success_animation_frame_number" `I.p` success_animation_frame_number_
        ]
  shortShow MessageGame
    { game = game_
    }
      = "MessageGame"
        ++ I.cc
        [ "game" `I.p` game_
        ]
  shortShow MessagePoll
    { poll           = poll_
    , description    = description_
    , _media         = _media_
    , can_add_option = can_add_option_
    }
      = "MessagePoll"
        ++ I.cc
        [ "poll"           `I.p` poll_
        , "description"    `I.p` description_
        , "_media"         `I.p` _media_
        , "can_add_option" `I.p` can_add_option_
        ]
  shortShow MessageStakeDice
    { initial_state     = initial_state_
    , final_state       = final_state_
    , value             = value_
    , stake_gram_amount = stake_gram_amount_
    , prize_gram_amount = prize_gram_amount_
    }
      = "MessageStakeDice"
        ++ I.cc
        [ "initial_state"     `I.p` initial_state_
        , "final_state"       `I.p` final_state_
        , "value"             `I.p` value_
        , "stake_gram_amount" `I.p` stake_gram_amount_
        , "prize_gram_amount" `I.p` prize_gram_amount_
        ]
  shortShow MessageStory
    { story_poster_chat_id = story_poster_chat_id_
    , story_id             = story_id_
    , via_mention          = via_mention_
    }
      = "MessageStory"
        ++ I.cc
        [ "story_poster_chat_id" `I.p` story_poster_chat_id_
        , "story_id"             `I.p` story_id_
        , "via_mention"          `I.p` via_mention_
        ]
  shortShow MessageWidget
    { width                       = width_
    , height                      = height_
    , html                        = html_
    , public_data                 = public_data_
    , chat_data                   = chat_data_
    , widget_id                   = widget_id_
    , caption                     = caption_
    , show_caption_above_media    = show_caption_above_media_
    , is_copy                     = is_copy_
    , can_send_queries            = can_send_queries_
    , can_send_background_queries = can_send_background_queries_
    }
      = "MessageWidget"
        ++ I.cc
        [ "width"                       `I.p` width_
        , "height"                      `I.p` height_
        , "html"                        `I.p` html_
        , "public_data"                 `I.p` public_data_
        , "chat_data"                   `I.p` chat_data_
        , "widget_id"                   `I.p` widget_id_
        , "caption"                     `I.p` caption_
        , "show_caption_above_media"    `I.p` show_caption_above_media_
        , "is_copy"                     `I.p` is_copy_
        , "can_send_queries"            `I.p` can_send_queries_
        , "can_send_background_queries" `I.p` can_send_background_queries_
        ]
  shortShow MessageChecklist
    { list = list_
    }
      = "MessageChecklist"
        ++ I.cc
        [ "list" `I.p` list_
        ]
  shortShow MessageInvoice
    { product_info          = product_info_
    , currency              = currency_
    , total_amount          = total_amount_
    , start_parameter       = start_parameter_
    , is_test               = is_test_
    , need_shipping_address = need_shipping_address_
    , receipt_message_id    = receipt_message_id_
    , paid_media            = paid_media_
    , paid_media_caption    = paid_media_caption_
    }
      = "MessageInvoice"
        ++ I.cc
        [ "product_info"          `I.p` product_info_
        , "currency"              `I.p` currency_
        , "total_amount"          `I.p` total_amount_
        , "start_parameter"       `I.p` start_parameter_
        , "is_test"               `I.p` is_test_
        , "need_shipping_address" `I.p` need_shipping_address_
        , "receipt_message_id"    `I.p` receipt_message_id_
        , "paid_media"            `I.p` paid_media_
        , "paid_media_caption"    `I.p` paid_media_caption_
        ]
  shortShow MessageCall
    { unique_id      = unique_id_
    , is_video       = is_video_
    , discard_reason = discard_reason_
    , duration       = duration_
    }
      = "MessageCall"
        ++ I.cc
        [ "unique_id"      `I.p` unique_id_
        , "is_video"       `I.p` is_video_
        , "discard_reason" `I.p` discard_reason_
        , "duration"       `I.p` duration_
        ]
  shortShow MessageGroupCall
    { unique_id             = unique_id_
    , is_active             = is_active_
    , was_missed            = was_missed_
    , is_video              = is_video_
    , duration              = duration_
    , other_participant_ids = other_participant_ids_
    }
      = "MessageGroupCall"
        ++ I.cc
        [ "unique_id"             `I.p` unique_id_
        , "is_active"             `I.p` is_active_
        , "was_missed"            `I.p` was_missed_
        , "is_video"              `I.p` is_video_
        , "duration"              `I.p` duration_
        , "other_participant_ids" `I.p` other_participant_ids_
        ]
  shortShow MessageVideoChatScheduled
    { group_call_id = group_call_id_
    , start_date    = start_date_
    }
      = "MessageVideoChatScheduled"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "start_date"    `I.p` start_date_
        ]
  shortShow MessageVideoChatStarted
    { group_call_id = group_call_id_
    }
      = "MessageVideoChatStarted"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        ]
  shortShow MessageVideoChatEnded
    { duration = duration_
    }
      = "MessageVideoChatEnded"
        ++ I.cc
        [ "duration" `I.p` duration_
        ]
  shortShow MessageInviteVideoChatParticipants
    { group_call_id = group_call_id_
    , user_ids      = user_ids_
    }
      = "MessageInviteVideoChatParticipants"
        ++ I.cc
        [ "group_call_id" `I.p` group_call_id_
        , "user_ids"      `I.p` user_ids_
        ]
  shortShow MessagePollOptionAdded
    { poll_message_id = poll_message_id_
    , option_id       = option_id_
    , text            = text_
    }
      = "MessagePollOptionAdded"
        ++ I.cc
        [ "poll_message_id" `I.p` poll_message_id_
        , "option_id"       `I.p` option_id_
        , "text"            `I.p` text_
        ]
  shortShow MessagePollOptionDeleted
    { poll_message_id = poll_message_id_
    , option_id       = option_id_
    , text            = text_
    }
      = "MessagePollOptionDeleted"
        ++ I.cc
        [ "poll_message_id" `I.p` poll_message_id_
        , "option_id"       `I.p` option_id_
        , "text"            `I.p` text_
        ]
  shortShow MessageBasicGroupChatCreate
    { title           = title_
    , member_user_ids = member_user_ids_
    }
      = "MessageBasicGroupChatCreate"
        ++ I.cc
        [ "title"           `I.p` title_
        , "member_user_ids" `I.p` member_user_ids_
        ]
  shortShow MessageSupergroupChatCreate
    { title = title_
    }
      = "MessageSupergroupChatCreate"
        ++ I.cc
        [ "title" `I.p` title_
        ]
  shortShow MessageChatChangeTitle
    { title = title_
    }
      = "MessageChatChangeTitle"
        ++ I.cc
        [ "title" `I.p` title_
        ]
  shortShow MessageChatChangePhoto
    { _photo = _photo_
    }
      = "MessageChatChangePhoto"
        ++ I.cc
        [ "_photo" `I.p` _photo_
        ]
  shortShow MessageChatDeletePhoto
      = "MessageChatDeletePhoto"
  shortShow MessageChatOwnerLeft
    { new_owner_user_id = new_owner_user_id_
    }
      = "MessageChatOwnerLeft"
        ++ I.cc
        [ "new_owner_user_id" `I.p` new_owner_user_id_
        ]
  shortShow MessageChatOwnerChanged
    { new_owner_user_id = new_owner_user_id_
    }
      = "MessageChatOwnerChanged"
        ++ I.cc
        [ "new_owner_user_id" `I.p` new_owner_user_id_
        ]
  shortShow MessageChatHasProtectedContentToggled
    { request_message_id        = request_message_id_
    , old_has_protected_content = old_has_protected_content_
    , new_has_protected_content = new_has_protected_content_
    }
      = "MessageChatHasProtectedContentToggled"
        ++ I.cc
        [ "request_message_id"        `I.p` request_message_id_
        , "old_has_protected_content" `I.p` old_has_protected_content_
        , "new_has_protected_content" `I.p` new_has_protected_content_
        ]
  shortShow MessageChatHasProtectedContentDisableRequested
    { is_expired = is_expired_
    }
      = "MessageChatHasProtectedContentDisableRequested"
        ++ I.cc
        [ "is_expired" `I.p` is_expired_
        ]
  shortShow MessageChatAddMembers
    { member_user_ids = member_user_ids_
    }
      = "MessageChatAddMembers"
        ++ I.cc
        [ "member_user_ids" `I.p` member_user_ids_
        ]
  shortShow MessageChatJoinByLink
      = "MessageChatJoinByLink"
  shortShow MessageChatJoinByRequest
      = "MessageChatJoinByRequest"
  shortShow MessageChatJoinFromCommunity
    { community_id = community_id_
    }
      = "MessageChatJoinFromCommunity"
        ++ I.cc
        [ "community_id" `I.p` community_id_
        ]
  shortShow MessageChatDeleteMember
    { user_id = user_id_
    }
      = "MessageChatDeleteMember"
        ++ I.cc
        [ "user_id" `I.p` user_id_
        ]
  shortShow MessageChatAddedToCommunity
    { community_id = community_id_
    }
      = "MessageChatAddedToCommunity"
        ++ I.cc
        [ "community_id" `I.p` community_id_
        ]
  shortShow MessageChatRemovedFromCommunity
      = "MessageChatRemovedFromCommunity"
  shortShow MessageChatUpgradeTo
    { supergroup_id = supergroup_id_
    }
      = "MessageChatUpgradeTo"
        ++ I.cc
        [ "supergroup_id" `I.p` supergroup_id_
        ]
  shortShow MessageChatUpgradeFrom
    { title          = title_
    , basic_group_id = basic_group_id_
    }
      = "MessageChatUpgradeFrom"
        ++ I.cc
        [ "title"          `I.p` title_
        , "basic_group_id" `I.p` basic_group_id_
        ]
  shortShow MessagePinMessage
    { message_id = message_id_
    }
      = "MessagePinMessage"
        ++ I.cc
        [ "message_id" `I.p` message_id_
        ]
  shortShow MessageScreenshotTaken
      = "MessageScreenshotTaken"
  shortShow MessageChatSetBackground
    { old_background_message_id = old_background_message_id_
    , background                = background_
    , only_for_self             = only_for_self_
    }
      = "MessageChatSetBackground"
        ++ I.cc
        [ "old_background_message_id" `I.p` old_background_message_id_
        , "background"                `I.p` background_
        , "only_for_self"             `I.p` only_for_self_
        ]
  shortShow MessageChatSetTheme
    { theme = theme_
    }
      = "MessageChatSetTheme"
        ++ I.cc
        [ "theme" `I.p` theme_
        ]
  shortShow MessageChatSetMessageAutoDeleteTime
    { message_auto_delete_time = message_auto_delete_time_
    , from_user_id             = from_user_id_
    }
      = "MessageChatSetMessageAutoDeleteTime"
        ++ I.cc
        [ "message_auto_delete_time" `I.p` message_auto_delete_time_
        , "from_user_id"             `I.p` from_user_id_
        ]
  shortShow MessageChatBoost
    { boost_count = boost_count_
    }
      = "MessageChatBoost"
        ++ I.cc
        [ "boost_count" `I.p` boost_count_
        ]
  shortShow MessageForumTopicCreated
    { name             = name_
    , is_name_implicit = is_name_implicit_
    , icon             = icon_
    }
      = "MessageForumTopicCreated"
        ++ I.cc
        [ "name"             `I.p` name_
        , "is_name_implicit" `I.p` is_name_implicit_
        , "icon"             `I.p` icon_
        ]
  shortShow MessageForumTopicEdited
    { name                      = name_
    , edit_icon_custom_emoji_id = edit_icon_custom_emoji_id_
    , icon_custom_emoji_id      = icon_custom_emoji_id_
    }
      = "MessageForumTopicEdited"
        ++ I.cc
        [ "name"                      `I.p` name_
        , "edit_icon_custom_emoji_id" `I.p` edit_icon_custom_emoji_id_
        , "icon_custom_emoji_id"      `I.p` icon_custom_emoji_id_
        ]
  shortShow MessageForumTopicIsClosedToggled
    { is_closed = is_closed_
    }
      = "MessageForumTopicIsClosedToggled"
        ++ I.cc
        [ "is_closed" `I.p` is_closed_
        ]
  shortShow MessageForumTopicIsHiddenToggled
    { is_hidden = is_hidden_
    }
      = "MessageForumTopicIsHiddenToggled"
        ++ I.cc
        [ "is_hidden" `I.p` is_hidden_
        ]
  shortShow MessageSuggestProfilePhoto
    { _photo = _photo_
    }
      = "MessageSuggestProfilePhoto"
        ++ I.cc
        [ "_photo" `I.p` _photo_
        ]
  shortShow MessageSuggestBirthdate
    { birthdate = birthdate_
    }
      = "MessageSuggestBirthdate"
        ++ I.cc
        [ "birthdate" `I.p` birthdate_
        ]
  shortShow MessageCustomServiceAction
    { _text = _text_
    }
      = "MessageCustomServiceAction"
        ++ I.cc
        [ "_text" `I.p` _text_
        ]
  shortShow MessageGameScore
    { game_message_id = game_message_id_
    , game_id         = game_id_
    , score           = score_
    }
      = "MessageGameScore"
        ++ I.cc
        [ "game_message_id" `I.p` game_message_id_
        , "game_id"         `I.p` game_id_
        , "score"           `I.p` score_
        ]
  shortShow MessageManagedBotCreated
    { bot_user_id         = bot_user_id_
    , manager_bot_user_id = manager_bot_user_id_
    }
      = "MessageManagedBotCreated"
        ++ I.cc
        [ "bot_user_id"         `I.p` bot_user_id_
        , "manager_bot_user_id" `I.p` manager_bot_user_id_
        ]
  shortShow MessageBotInvite
    { inviter_user_id = inviter_user_id_
    }
      = "MessageBotInvite"
        ++ I.cc
        [ "inviter_user_id" `I.p` inviter_user_id_
        ]
  shortShow MessagePaymentSuccessful
    { invoice_chat_id         = invoice_chat_id_
    , invoice_message_id      = invoice_message_id_
    , currency                = currency_
    , total_amount            = total_amount_
    , subscription_until_date = subscription_until_date_
    , is_recurring            = is_recurring_
    , is_first_recurring      = is_first_recurring_
    , invoice_name            = invoice_name_
    }
      = "MessagePaymentSuccessful"
        ++ I.cc
        [ "invoice_chat_id"         `I.p` invoice_chat_id_
        , "invoice_message_id"      `I.p` invoice_message_id_
        , "currency"                `I.p` currency_
        , "total_amount"            `I.p` total_amount_
        , "subscription_until_date" `I.p` subscription_until_date_
        , "is_recurring"            `I.p` is_recurring_
        , "is_first_recurring"      `I.p` is_first_recurring_
        , "invoice_name"            `I.p` invoice_name_
        ]
  shortShow MessagePaymentSuccessfulBot
    { currency                   = currency_
    , total_amount               = total_amount_
    , subscription_until_date    = subscription_until_date_
    , is_recurring               = is_recurring_
    , is_first_recurring         = is_first_recurring_
    , invoice_payload            = invoice_payload_
    , shipping_option_id         = shipping_option_id_
    , order_info                 = order_info_
    , telegram_payment_charge_id = telegram_payment_charge_id_
    , provider_payment_charge_id = provider_payment_charge_id_
    }
      = "MessagePaymentSuccessfulBot"
        ++ I.cc
        [ "currency"                   `I.p` currency_
        , "total_amount"               `I.p` total_amount_
        , "subscription_until_date"    `I.p` subscription_until_date_
        , "is_recurring"               `I.p` is_recurring_
        , "is_first_recurring"         `I.p` is_first_recurring_
        , "invoice_payload"            `I.p` invoice_payload_
        , "shipping_option_id"         `I.p` shipping_option_id_
        , "order_info"                 `I.p` order_info_
        , "telegram_payment_charge_id" `I.p` telegram_payment_charge_id_
        , "provider_payment_charge_id" `I.p` provider_payment_charge_id_
        ]
  shortShow MessagePaymentRefunded
    { owner_id                   = owner_id_
    , currency                   = currency_
    , total_amount               = total_amount_
    , invoice_payload            = invoice_payload_
    , telegram_payment_charge_id = telegram_payment_charge_id_
    , provider_payment_charge_id = provider_payment_charge_id_
    }
      = "MessagePaymentRefunded"
        ++ I.cc
        [ "owner_id"                   `I.p` owner_id_
        , "currency"                   `I.p` currency_
        , "total_amount"               `I.p` total_amount_
        , "invoice_payload"            `I.p` invoice_payload_
        , "telegram_payment_charge_id" `I.p` telegram_payment_charge_id_
        , "provider_payment_charge_id" `I.p` provider_payment_charge_id_
        ]
  shortShow MessageGiftedPremium
    { gifter_user_id        = gifter_user_id_
    , receiver_user_id      = receiver_user_id_
    , text                  = text_
    , currency              = currency_
    , amount                = amount_
    , cryptocurrency        = cryptocurrency_
    , cryptocurrency_amount = cryptocurrency_amount_
    , month_count           = month_count_
    , day_count             = day_count_
    , sticker               = sticker_
    }
      = "MessageGiftedPremium"
        ++ I.cc
        [ "gifter_user_id"        `I.p` gifter_user_id_
        , "receiver_user_id"      `I.p` receiver_user_id_
        , "text"                  `I.p` text_
        , "currency"              `I.p` currency_
        , "amount"                `I.p` amount_
        , "cryptocurrency"        `I.p` cryptocurrency_
        , "cryptocurrency_amount" `I.p` cryptocurrency_amount_
        , "month_count"           `I.p` month_count_
        , "day_count"             `I.p` day_count_
        , "sticker"               `I.p` sticker_
        ]
  shortShow MessagePremiumGiftCode
    { creator_id            = creator_id_
    , text                  = text_
    , is_from_giveaway      = is_from_giveaway_
    , is_unclaimed          = is_unclaimed_
    , currency              = currency_
    , amount                = amount_
    , cryptocurrency        = cryptocurrency_
    , cryptocurrency_amount = cryptocurrency_amount_
    , month_count           = month_count_
    , day_count             = day_count_
    , sticker               = sticker_
    , code                  = code_
    }
      = "MessagePremiumGiftCode"
        ++ I.cc
        [ "creator_id"            `I.p` creator_id_
        , "text"                  `I.p` text_
        , "is_from_giveaway"      `I.p` is_from_giveaway_
        , "is_unclaimed"          `I.p` is_unclaimed_
        , "currency"              `I.p` currency_
        , "amount"                `I.p` amount_
        , "cryptocurrency"        `I.p` cryptocurrency_
        , "cryptocurrency_amount" `I.p` cryptocurrency_amount_
        , "month_count"           `I.p` month_count_
        , "day_count"             `I.p` day_count_
        , "sticker"               `I.p` sticker_
        , "code"                  `I.p` code_
        ]
  shortShow MessageGiveawayCreated
    { star_count = star_count_
    }
      = "MessageGiveawayCreated"
        ++ I.cc
        [ "star_count" `I.p` star_count_
        ]
  shortShow MessageGiveaway
    { parameters   = parameters_
    , winner_count = winner_count_
    , prize        = prize_
    , sticker      = sticker_
    }
      = "MessageGiveaway"
        ++ I.cc
        [ "parameters"   `I.p` parameters_
        , "winner_count" `I.p` winner_count_
        , "prize"        `I.p` prize_
        , "sticker"      `I.p` sticker_
        ]
  shortShow MessageGiveawayCompleted
    { giveaway_message_id   = giveaway_message_id_
    , winner_count          = winner_count_
    , is_star_giveaway      = is_star_giveaway_
    , unclaimed_prize_count = unclaimed_prize_count_
    }
      = "MessageGiveawayCompleted"
        ++ I.cc
        [ "giveaway_message_id"   `I.p` giveaway_message_id_
        , "winner_count"          `I.p` winner_count_
        , "is_star_giveaway"      `I.p` is_star_giveaway_
        , "unclaimed_prize_count" `I.p` unclaimed_prize_count_
        ]
  shortShow MessageGiveawayWinners
    { boosted_chat_id               = boosted_chat_id_
    , giveaway_message_id           = giveaway_message_id_
    , additional_chat_count         = additional_chat_count_
    , actual_winners_selection_date = actual_winners_selection_date_
    , only_new_members              = only_new_members_
    , was_refunded                  = was_refunded_
    , prize                         = prize_
    , prize_description             = prize_description_
    , winner_count                  = winner_count_
    , winner_user_ids               = winner_user_ids_
    , unclaimed_prize_count         = unclaimed_prize_count_
    }
      = "MessageGiveawayWinners"
        ++ I.cc
        [ "boosted_chat_id"               `I.p` boosted_chat_id_
        , "giveaway_message_id"           `I.p` giveaway_message_id_
        , "additional_chat_count"         `I.p` additional_chat_count_
        , "actual_winners_selection_date" `I.p` actual_winners_selection_date_
        , "only_new_members"              `I.p` only_new_members_
        , "was_refunded"                  `I.p` was_refunded_
        , "prize"                         `I.p` prize_
        , "prize_description"             `I.p` prize_description_
        , "winner_count"                  `I.p` winner_count_
        , "winner_user_ids"               `I.p` winner_user_ids_
        , "unclaimed_prize_count"         `I.p` unclaimed_prize_count_
        ]
  shortShow MessageGiftedStars
    { gifter_user_id        = gifter_user_id_
    , receiver_user_id      = receiver_user_id_
    , currency              = currency_
    , amount                = amount_
    , cryptocurrency        = cryptocurrency_
    , cryptocurrency_amount = cryptocurrency_amount_
    , star_count            = star_count_
    , transaction_id        = transaction_id_
    , sticker               = sticker_
    }
      = "MessageGiftedStars"
        ++ I.cc
        [ "gifter_user_id"        `I.p` gifter_user_id_
        , "receiver_user_id"      `I.p` receiver_user_id_
        , "currency"              `I.p` currency_
        , "amount"                `I.p` amount_
        , "cryptocurrency"        `I.p` cryptocurrency_
        , "cryptocurrency_amount" `I.p` cryptocurrency_amount_
        , "star_count"            `I.p` star_count_
        , "transaction_id"        `I.p` transaction_id_
        , "sticker"               `I.p` sticker_
        ]
  shortShow MessageGiftedGrams
    { gifter_user_id   = gifter_user_id_
    , receiver_user_id = receiver_user_id_
    , gram_amount      = gram_amount_
    , transaction_id   = transaction_id_
    , sticker          = sticker_
    }
      = "MessageGiftedGrams"
        ++ I.cc
        [ "gifter_user_id"   `I.p` gifter_user_id_
        , "receiver_user_id" `I.p` receiver_user_id_
        , "gram_amount"      `I.p` gram_amount_
        , "transaction_id"   `I.p` transaction_id_
        , "sticker"          `I.p` sticker_
        ]
  shortShow MessageGiveawayPrizeStars
    { star_count          = star_count_
    , transaction_id      = transaction_id_
    , boosted_chat_id     = boosted_chat_id_
    , giveaway_message_id = giveaway_message_id_
    , is_unclaimed        = is_unclaimed_
    , sticker             = sticker_
    }
      = "MessageGiveawayPrizeStars"
        ++ I.cc
        [ "star_count"          `I.p` star_count_
        , "transaction_id"      `I.p` transaction_id_
        , "boosted_chat_id"     `I.p` boosted_chat_id_
        , "giveaway_message_id" `I.p` giveaway_message_id_
        , "is_unclaimed"        `I.p` is_unclaimed_
        , "sticker"             `I.p` sticker_
        ]
  shortShow MessageTonWalletTransfer
    { sender_user_id        = sender_user_id_
    , transaction_id        = transaction_id_
    , peer_address          = peer_address_
    , _amount               = _amount_
    , comment               = comment_
    , is_comment_encrypted  = is_comment_encrypted_
    , on_ramp_provider_name = on_ramp_provider_name_
    }
      = "MessageTonWalletTransfer"
        ++ I.cc
        [ "sender_user_id"        `I.p` sender_user_id_
        , "transaction_id"        `I.p` transaction_id_
        , "peer_address"          `I.p` peer_address_
        , "_amount"               `I.p` _amount_
        , "comment"               `I.p` comment_
        , "is_comment_encrypted"  `I.p` is_comment_encrypted_
        , "on_ramp_provider_name" `I.p` on_ramp_provider_name_
        ]
  shortShow MessageTonConnectRequest
    { session_id = session_id_
    , state      = state_
    , dapp_name  = dapp_name_
    , topic      = topic_
    , trace_id   = trace_id_
    }
      = "MessageTonConnectRequest"
        ++ I.cc
        [ "session_id" `I.p` session_id_
        , "state"      `I.p` state_
        , "dapp_name"  `I.p` dapp_name_
        , "topic"      `I.p` topic_
        , "trace_id"   `I.p` trace_id_
        ]
  shortShow MessageGift
    { gift                       = gift_
    , sender_id                  = sender_id_
    , receiver_id                = receiver_id_
    , received_gift_id           = received_gift_id_
    , text                       = text_
    , unique_gift_number         = unique_gift_number_
    , sell_star_count            = sell_star_count_
    , prepaid_upgrade_star_count = prepaid_upgrade_star_count_
    , is_upgrade_separate        = is_upgrade_separate_
    , is_from_auction            = is_from_auction_
    , is_private                 = is_private_
    , is_saved                   = is_saved_
    , is_prepaid_upgrade         = is_prepaid_upgrade_
    , can_be_upgraded            = can_be_upgraded_
    , can_be_deleted             = can_be_deleted_
    , was_converted              = was_converted_
    , was_upgraded               = was_upgraded_
    , was_refunded               = was_refunded_
    , upgraded_received_gift_id  = upgraded_received_gift_id_
    , prepaid_upgrade_hash       = prepaid_upgrade_hash_
    }
      = "MessageGift"
        ++ I.cc
        [ "gift"                       `I.p` gift_
        , "sender_id"                  `I.p` sender_id_
        , "receiver_id"                `I.p` receiver_id_
        , "received_gift_id"           `I.p` received_gift_id_
        , "text"                       `I.p` text_
        , "unique_gift_number"         `I.p` unique_gift_number_
        , "sell_star_count"            `I.p` sell_star_count_
        , "prepaid_upgrade_star_count" `I.p` prepaid_upgrade_star_count_
        , "is_upgrade_separate"        `I.p` is_upgrade_separate_
        , "is_from_auction"            `I.p` is_from_auction_
        , "is_private"                 `I.p` is_private_
        , "is_saved"                   `I.p` is_saved_
        , "is_prepaid_upgrade"         `I.p` is_prepaid_upgrade_
        , "can_be_upgraded"            `I.p` can_be_upgraded_
        , "can_be_deleted"             `I.p` can_be_deleted_
        , "was_converted"              `I.p` was_converted_
        , "was_upgraded"               `I.p` was_upgraded_
        , "was_refunded"               `I.p` was_refunded_
        , "upgraded_received_gift_id"  `I.p` upgraded_received_gift_id_
        , "prepaid_upgrade_hash"       `I.p` prepaid_upgrade_hash_
        ]
  shortShow MessageUpgradedGift
    { _gift                            = _gift_
    , sender_id                        = sender_id_
    , receiver_id                      = receiver_id_
    , origin                           = origin_
    , received_gift_id                 = received_gift_id_
    , text                             = text_
    , is_private                       = is_private_
    , is_saved                         = is_saved_
    , can_be_transferred               = can_be_transferred_
    , was_transferred                  = was_transferred_
    , transfer_star_count              = transfer_star_count_
    , drop_original_details_star_count = drop_original_details_star_count_
    , next_transfer_date               = next_transfer_date_
    , next_resale_date                 = next_resale_date_
    , mint_date                        = mint_date_
    , craft_date                       = craft_date_
    }
      = "MessageUpgradedGift"
        ++ I.cc
        [ "_gift"                            `I.p` _gift_
        , "sender_id"                        `I.p` sender_id_
        , "receiver_id"                      `I.p` receiver_id_
        , "origin"                           `I.p` origin_
        , "received_gift_id"                 `I.p` received_gift_id_
        , "text"                             `I.p` text_
        , "is_private"                       `I.p` is_private_
        , "is_saved"                         `I.p` is_saved_
        , "can_be_transferred"               `I.p` can_be_transferred_
        , "was_transferred"                  `I.p` was_transferred_
        , "transfer_star_count"              `I.p` transfer_star_count_
        , "drop_original_details_star_count" `I.p` drop_original_details_star_count_
        , "next_transfer_date"               `I.p` next_transfer_date_
        , "next_resale_date"                 `I.p` next_resale_date_
        , "mint_date"                        `I.p` mint_date_
        , "craft_date"                       `I.p` craft_date_
        ]
  shortShow MessageRefundedUpgradedGift
    { gift        = gift_
    , sender_id   = sender_id_
    , receiver_id = receiver_id_
    , origin      = origin_
    }
      = "MessageRefundedUpgradedGift"
        ++ I.cc
        [ "gift"        `I.p` gift_
        , "sender_id"   `I.p` sender_id_
        , "receiver_id" `I.p` receiver_id_
        , "origin"      `I.p` origin_
        ]
  shortShow MessageUpgradedGiftPurchaseOffer
    { _gift           = _gift_
    , _state          = _state_
    , price           = price_
    , expiration_date = expiration_date_
    }
      = "MessageUpgradedGiftPurchaseOffer"
        ++ I.cc
        [ "_gift"           `I.p` _gift_
        , "_state"          `I.p` _state_
        , "price"           `I.p` price_
        , "expiration_date" `I.p` expiration_date_
        ]
  shortShow MessageUpgradedGiftPurchaseOfferRejected
    { _gift            = _gift_
    , price            = price_
    , offer_message_id = offer_message_id_
    , was_expired      = was_expired_
    }
      = "MessageUpgradedGiftPurchaseOfferRejected"
        ++ I.cc
        [ "_gift"            `I.p` _gift_
        , "price"            `I.p` price_
        , "offer_message_id" `I.p` offer_message_id_
        , "was_expired"      `I.p` was_expired_
        ]
  shortShow MessageUpgradedGiftOnChainPurchaseOffer
    { _gift            = _gift_
    , is_buyer         = is_buyer_
    , __state          = __state_
    , offer_address    = offer_address_
    , _gram_amount     = _gram_amount_
    , fee_basis_points = fee_basis_points_
    , expiration_date  = expiration_date_
    , offer_message_id = offer_message_id_
    }
      = "MessageUpgradedGiftOnChainPurchaseOffer"
        ++ I.cc
        [ "_gift"            `I.p` _gift_
        , "is_buyer"         `I.p` is_buyer_
        , "__state"          `I.p` __state_
        , "offer_address"    `I.p` offer_address_
        , "_gram_amount"     `I.p` _gram_amount_
        , "fee_basis_points" `I.p` fee_basis_points_
        , "expiration_date"  `I.p` expiration_date_
        , "offer_message_id" `I.p` offer_message_id_
        ]
  shortShow MessagePaidMessagesRefunded
    { message_count = message_count_
    , star_count    = star_count_
    }
      = "MessagePaidMessagesRefunded"
        ++ I.cc
        [ "message_count" `I.p` message_count_
        , "star_count"    `I.p` star_count_
        ]
  shortShow MessagePaidMessagePriceChanged
    { paid_message_star_count = paid_message_star_count_
    }
      = "MessagePaidMessagePriceChanged"
        ++ I.cc
        [ "paid_message_star_count" `I.p` paid_message_star_count_
        ]
  shortShow MessageDirectMessagePriceChanged
    { is_enabled              = is_enabled_
    , paid_message_star_count = paid_message_star_count_
    }
      = "MessageDirectMessagePriceChanged"
        ++ I.cc
        [ "is_enabled"              `I.p` is_enabled_
        , "paid_message_star_count" `I.p` paid_message_star_count_
        ]
  shortShow MessageUnpaidMessagesAllowedByLink
      = "MessageUnpaidMessagesAllowedByLink"
  shortShow MessageChecklistTasksDone
    { checklist_message_id        = checklist_message_id_
    , marked_as_done_task_ids     = marked_as_done_task_ids_
    , marked_as_not_done_task_ids = marked_as_not_done_task_ids_
    }
      = "MessageChecklistTasksDone"
        ++ I.cc
        [ "checklist_message_id"        `I.p` checklist_message_id_
        , "marked_as_done_task_ids"     `I.p` marked_as_done_task_ids_
        , "marked_as_not_done_task_ids" `I.p` marked_as_not_done_task_ids_
        ]
  shortShow MessageChecklistTasksAdded
    { checklist_message_id = checklist_message_id_
    , tasks                = tasks_
    }
      = "MessageChecklistTasksAdded"
        ++ I.cc
        [ "checklist_message_id" `I.p` checklist_message_id_
        , "tasks"                `I.p` tasks_
        ]
  shortShow MessageSuggestedPostApprovalFailed
    { suggested_post_message_id = suggested_post_message_id_
    , _price                    = _price_
    }
      = "MessageSuggestedPostApprovalFailed"
        ++ I.cc
        [ "suggested_post_message_id" `I.p` suggested_post_message_id_
        , "_price"                    `I.p` _price_
        ]
  shortShow MessageSuggestedPostApproved
    { suggested_post_message_id = suggested_post_message_id_
    , _price                    = _price_
    , send_date                 = send_date_
    }
      = "MessageSuggestedPostApproved"
        ++ I.cc
        [ "suggested_post_message_id" `I.p` suggested_post_message_id_
        , "_price"                    `I.p` _price_
        , "send_date"                 `I.p` send_date_
        ]
  shortShow MessageSuggestedPostDeclined
    { suggested_post_message_id = suggested_post_message_id_
    , comment                   = comment_
    }
      = "MessageSuggestedPostDeclined"
        ++ I.cc
        [ "suggested_post_message_id" `I.p` suggested_post_message_id_
        , "comment"                   `I.p` comment_
        ]
  shortShow MessageSuggestedPostPaid
    { suggested_post_message_id = suggested_post_message_id_
    , star_amount               = star_amount_
    , gram_amount               = gram_amount_
    }
      = "MessageSuggestedPostPaid"
        ++ I.cc
        [ "suggested_post_message_id" `I.p` suggested_post_message_id_
        , "star_amount"               `I.p` star_amount_
        , "gram_amount"               `I.p` gram_amount_
        ]
  shortShow MessageSuggestedPostRefunded
    { suggested_post_message_id = suggested_post_message_id_
    , reason                    = reason_
    }
      = "MessageSuggestedPostRefunded"
        ++ I.cc
        [ "suggested_post_message_id" `I.p` suggested_post_message_id_
        , "reason"                    `I.p` reason_
        ]
  shortShow MessageContactRegistered
      = "MessageContactRegistered"
  shortShow MessageUsersShared
    { users     = users_
    , button_id = button_id_
    }
      = "MessageUsersShared"
        ++ I.cc
        [ "users"     `I.p` users_
        , "button_id" `I.p` button_id_
        ]
  shortShow MessageChatShared
    { chat      = chat_
    , button_id = button_id_
    }
      = "MessageChatShared"
        ++ I.cc
        [ "chat"      `I.p` chat_
        , "button_id" `I.p` button_id_
        ]
  shortShow MessageBotWriteAccessAllowed
    { _reason = _reason_
    }
      = "MessageBotWriteAccessAllowed"
        ++ I.cc
        [ "_reason" `I.p` _reason_
        ]
  shortShow MessageWebAppDataSent
    { button_text = button_text_
    }
      = "MessageWebAppDataSent"
        ++ I.cc
        [ "button_text" `I.p` button_text_
        ]
  shortShow MessageWebAppDataReceived
    { button_text = button_text_
    , _data       = _data_
    }
      = "MessageWebAppDataReceived"
        ++ I.cc
        [ "button_text" `I.p` button_text_
        , "_data"       `I.p` _data_
        ]
  shortShow MessagePassportDataSent
    { types = types_
    }
      = "MessagePassportDataSent"
        ++ I.cc
        [ "types" `I.p` types_
        ]
  shortShow MessagePassportDataReceived
    { elements    = elements_
    , credentials = credentials_
    }
      = "MessagePassportDataReceived"
        ++ I.cc
        [ "elements"    `I.p` elements_
        , "credentials" `I.p` credentials_
        ]
  shortShow MessageProximityAlertTriggered
    { traveler_id = traveler_id_
    , watcher_id  = watcher_id_
    , distance    = distance_
    }
      = "MessageProximityAlertTriggered"
        ++ I.cc
        [ "traveler_id" `I.p` traveler_id_
        , "watcher_id"  `I.p` watcher_id_
        , "distance"    `I.p` distance_
        ]
  shortShow MessageUnsupported
      = "MessageUnsupported"

instance AT.FromJSON MessageContent where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "messageText"                                    -> parseMessageText v
      "messageRichMessage"                             -> parseMessageRichMessage v
      "messageAnimation"                               -> parseMessageAnimation v
      "messageAudio"                                   -> parseMessageAudio v
      "messageDocument"                                -> parseMessageDocument v
      "messagePaidMedia"                               -> parseMessagePaidMedia v
      "messagePhoto"                                   -> parseMessagePhoto v
      "messageSticker"                                 -> parseMessageSticker v
      "messageVideo"                                   -> parseMessageVideo v
      "messageVideoNote"                               -> parseMessageVideoNote v
      "messageVoiceNote"                               -> parseMessageVoiceNote v
      "messageExpiredPhoto"                            -> pure MessageExpiredPhoto
      "messageExpiredVideo"                            -> pure MessageExpiredVideo
      "messageExpiredVideoNote"                        -> pure MessageExpiredVideoNote
      "messageExpiredVoiceNote"                        -> pure MessageExpiredVoiceNote
      "messageLiveLocation"                            -> parseMessageLiveLocation v
      "messageLocation"                                -> parseMessageLocation v
      "messageVenue"                                   -> parseMessageVenue v
      "messageContact"                                 -> parseMessageContact v
      "messageAnimatedEmoji"                           -> parseMessageAnimatedEmoji v
      "messageDice"                                    -> parseMessageDice v
      "messageGame"                                    -> parseMessageGame v
      "messagePoll"                                    -> parseMessagePoll v
      "messageStakeDice"                               -> parseMessageStakeDice v
      "messageStory"                                   -> parseMessageStory v
      "messageWidget"                                  -> parseMessageWidget v
      "messageChecklist"                               -> parseMessageChecklist v
      "messageInvoice"                                 -> parseMessageInvoice v
      "messageCall"                                    -> parseMessageCall v
      "messageGroupCall"                               -> parseMessageGroupCall v
      "messageVideoChatScheduled"                      -> parseMessageVideoChatScheduled v
      "messageVideoChatStarted"                        -> parseMessageVideoChatStarted v
      "messageVideoChatEnded"                          -> parseMessageVideoChatEnded v
      "messageInviteVideoChatParticipants"             -> parseMessageInviteVideoChatParticipants v
      "messagePollOptionAdded"                         -> parseMessagePollOptionAdded v
      "messagePollOptionDeleted"                       -> parseMessagePollOptionDeleted v
      "messageBasicGroupChatCreate"                    -> parseMessageBasicGroupChatCreate v
      "messageSupergroupChatCreate"                    -> parseMessageSupergroupChatCreate v
      "messageChatChangeTitle"                         -> parseMessageChatChangeTitle v
      "messageChatChangePhoto"                         -> parseMessageChatChangePhoto v
      "messageChatDeletePhoto"                         -> pure MessageChatDeletePhoto
      "messageChatOwnerLeft"                           -> parseMessageChatOwnerLeft v
      "messageChatOwnerChanged"                        -> parseMessageChatOwnerChanged v
      "messageChatHasProtectedContentToggled"          -> parseMessageChatHasProtectedContentToggled v
      "messageChatHasProtectedContentDisableRequested" -> parseMessageChatHasProtectedContentDisableRequested v
      "messageChatAddMembers"                          -> parseMessageChatAddMembers v
      "messageChatJoinByLink"                          -> pure MessageChatJoinByLink
      "messageChatJoinByRequest"                       -> pure MessageChatJoinByRequest
      "messageChatJoinFromCommunity"                   -> parseMessageChatJoinFromCommunity v
      "messageChatDeleteMember"                        -> parseMessageChatDeleteMember v
      "messageChatAddedToCommunity"                    -> parseMessageChatAddedToCommunity v
      "messageChatRemovedFromCommunity"                -> pure MessageChatRemovedFromCommunity
      "messageChatUpgradeTo"                           -> parseMessageChatUpgradeTo v
      "messageChatUpgradeFrom"                         -> parseMessageChatUpgradeFrom v
      "messagePinMessage"                              -> parseMessagePinMessage v
      "messageScreenshotTaken"                         -> pure MessageScreenshotTaken
      "messageChatSetBackground"                       -> parseMessageChatSetBackground v
      "messageChatSetTheme"                            -> parseMessageChatSetTheme v
      "messageChatSetMessageAutoDeleteTime"            -> parseMessageChatSetMessageAutoDeleteTime v
      "messageChatBoost"                               -> parseMessageChatBoost v
      "messageForumTopicCreated"                       -> parseMessageForumTopicCreated v
      "messageForumTopicEdited"                        -> parseMessageForumTopicEdited v
      "messageForumTopicIsClosedToggled"               -> parseMessageForumTopicIsClosedToggled v
      "messageForumTopicIsHiddenToggled"               -> parseMessageForumTopicIsHiddenToggled v
      "messageSuggestProfilePhoto"                     -> parseMessageSuggestProfilePhoto v
      "messageSuggestBirthdate"                        -> parseMessageSuggestBirthdate v
      "messageCustomServiceAction"                     -> parseMessageCustomServiceAction v
      "messageGameScore"                               -> parseMessageGameScore v
      "messageManagedBotCreated"                       -> parseMessageManagedBotCreated v
      "messageBotInvite"                               -> parseMessageBotInvite v
      "messagePaymentSuccessful"                       -> parseMessagePaymentSuccessful v
      "messagePaymentSuccessfulBot"                    -> parseMessagePaymentSuccessfulBot v
      "messagePaymentRefunded"                         -> parseMessagePaymentRefunded v
      "messageGiftedPremium"                           -> parseMessageGiftedPremium v
      "messagePremiumGiftCode"                         -> parseMessagePremiumGiftCode v
      "messageGiveawayCreated"                         -> parseMessageGiveawayCreated v
      "messageGiveaway"                                -> parseMessageGiveaway v
      "messageGiveawayCompleted"                       -> parseMessageGiveawayCompleted v
      "messageGiveawayWinners"                         -> parseMessageGiveawayWinners v
      "messageGiftedStars"                             -> parseMessageGiftedStars v
      "messageGiftedGrams"                             -> parseMessageGiftedGrams v
      "messageGiveawayPrizeStars"                      -> parseMessageGiveawayPrizeStars v
      "messageTonWalletTransfer"                       -> parseMessageTonWalletTransfer v
      "messageTonConnectRequest"                       -> parseMessageTonConnectRequest v
      "messageGift"                                    -> parseMessageGift v
      "messageUpgradedGift"                            -> parseMessageUpgradedGift v
      "messageRefundedUpgradedGift"                    -> parseMessageRefundedUpgradedGift v
      "messageUpgradedGiftPurchaseOffer"               -> parseMessageUpgradedGiftPurchaseOffer v
      "messageUpgradedGiftPurchaseOfferRejected"       -> parseMessageUpgradedGiftPurchaseOfferRejected v
      "messageUpgradedGiftOnChainPurchaseOffer"        -> parseMessageUpgradedGiftOnChainPurchaseOffer v
      "messagePaidMessagesRefunded"                    -> parseMessagePaidMessagesRefunded v
      "messagePaidMessagePriceChanged"                 -> parseMessagePaidMessagePriceChanged v
      "messageDirectMessagePriceChanged"               -> parseMessageDirectMessagePriceChanged v
      "messageUnpaidMessagesAllowedByLink"             -> pure MessageUnpaidMessagesAllowedByLink
      "messageChecklistTasksDone"                      -> parseMessageChecklistTasksDone v
      "messageChecklistTasksAdded"                     -> parseMessageChecklistTasksAdded v
      "messageSuggestedPostApprovalFailed"             -> parseMessageSuggestedPostApprovalFailed v
      "messageSuggestedPostApproved"                   -> parseMessageSuggestedPostApproved v
      "messageSuggestedPostDeclined"                   -> parseMessageSuggestedPostDeclined v
      "messageSuggestedPostPaid"                       -> parseMessageSuggestedPostPaid v
      "messageSuggestedPostRefunded"                   -> parseMessageSuggestedPostRefunded v
      "messageContactRegistered"                       -> pure MessageContactRegistered
      "messageUsersShared"                             -> parseMessageUsersShared v
      "messageChatShared"                              -> parseMessageChatShared v
      "messageBotWriteAccessAllowed"                   -> parseMessageBotWriteAccessAllowed v
      "messageWebAppDataSent"                          -> parseMessageWebAppDataSent v
      "messageWebAppDataReceived"                      -> parseMessageWebAppDataReceived v
      "messagePassportDataSent"                        -> parseMessagePassportDataSent v
      "messagePassportDataReceived"                    -> parseMessagePassportDataReceived v
      "messageProximityAlertTriggered"                 -> parseMessageProximityAlertTriggered v
      "messageUnsupported"                             -> pure MessageUnsupported
      _                                                -> mempty
    
    where
      parseMessageText :: A.Value -> AT.Parser MessageContent
      parseMessageText = A.withObject "MessageText" $ \o -> do
        text_                 <- o A..:?  "text"
        link_preview_         <- o A..:?  "link_preview"
        link_preview_options_ <- o A..:?  "link_preview_options"
        pure $ MessageText
          { text                 = text_
          , link_preview         = link_preview_
          , link_preview_options = link_preview_options_
          }
      parseMessageRichMessage :: A.Value -> AT.Parser MessageContent
      parseMessageRichMessage = A.withObject "MessageRichMessage" $ \o -> do
        message_ <- o A..:?  "message"
        pure $ MessageRichMessage
          { message = message_
          }
      parseMessageAnimation :: A.Value -> AT.Parser MessageContent
      parseMessageAnimation = A.withObject "MessageAnimation" $ \o -> do
        animation_                <- o A..:?  "animation"
        caption_                  <- o A..:?  "caption"
        show_caption_above_media_ <- o A..:?  "show_caption_above_media"
        has_spoiler_              <- o A..:?  "has_spoiler"
        is_secret_                <- o A..:?  "is_secret"
        pure $ MessageAnimation
          { animation                = animation_
          , caption                  = caption_
          , show_caption_above_media = show_caption_above_media_
          , has_spoiler              = has_spoiler_
          , is_secret                = is_secret_
          }
      parseMessageAudio :: A.Value -> AT.Parser MessageContent
      parseMessageAudio = A.withObject "MessageAudio" $ \o -> do
        audio_   <- o A..:?  "audio"
        caption_ <- o A..:?  "caption"
        pure $ MessageAudio
          { audio   = audio_
          , caption = caption_
          }
      parseMessageDocument :: A.Value -> AT.Parser MessageContent
      parseMessageDocument = A.withObject "MessageDocument" $ \o -> do
        document_ <- o A..:?  "document"
        caption_  <- o A..:?  "caption"
        pure $ MessageDocument
          { document = document_
          , caption  = caption_
          }
      parseMessagePaidMedia :: A.Value -> AT.Parser MessageContent
      parseMessagePaidMedia = A.withObject "MessagePaidMedia" $ \o -> do
        star_count_               <- o A..:?  "star_count"
        media_                    <- o A..:?  "media"
        caption_                  <- o A..:?  "caption"
        show_caption_above_media_ <- o A..:?  "show_caption_above_media"
        pure $ MessagePaidMedia
          { star_count               = star_count_
          , media                    = media_
          , caption                  = caption_
          , show_caption_above_media = show_caption_above_media_
          }
      parseMessagePhoto :: A.Value -> AT.Parser MessageContent
      parseMessagePhoto = A.withObject "MessagePhoto" $ \o -> do
        photo_                    <- o A..:?  "photo"
        video_                    <- o A..:?  "video"
        caption_                  <- o A..:?  "caption"
        show_caption_above_media_ <- o A..:?  "show_caption_above_media"
        has_spoiler_              <- o A..:?  "has_spoiler"
        is_secret_                <- o A..:?  "is_secret"
        pure $ MessagePhoto
          { photo                    = photo_
          , video                    = video_
          , caption                  = caption_
          , show_caption_above_media = show_caption_above_media_
          , has_spoiler              = has_spoiler_
          , is_secret                = is_secret_
          }
      parseMessageSticker :: A.Value -> AT.Parser MessageContent
      parseMessageSticker = A.withObject "MessageSticker" $ \o -> do
        sticker_    <- o A..:?  "sticker"
        is_premium_ <- o A..:?  "is_premium"
        pure $ MessageSticker
          { sticker    = sticker_
          , is_premium = is_premium_
          }
      parseMessageVideo :: A.Value -> AT.Parser MessageContent
      parseMessageVideo = A.withObject "MessageVideo" $ \o -> do
        video_                    <- o A..:?  "video"
        alternative_videos_       <- o A..:?  "alternative_videos"
        storyboards_              <- o A..:?  "storyboards"
        cover_                    <- o A..:?  "cover"
        start_timestamp_          <- o A..:?  "start_timestamp"
        caption_                  <- o A..:?  "caption"
        show_caption_above_media_ <- o A..:?  "show_caption_above_media"
        has_spoiler_              <- o A..:?  "has_spoiler"
        is_secret_                <- o A..:?  "is_secret"
        pure $ MessageVideo
          { video                    = video_
          , alternative_videos       = alternative_videos_
          , storyboards              = storyboards_
          , cover                    = cover_
          , start_timestamp          = start_timestamp_
          , caption                  = caption_
          , show_caption_above_media = show_caption_above_media_
          , has_spoiler              = has_spoiler_
          , is_secret                = is_secret_
          }
      parseMessageVideoNote :: A.Value -> AT.Parser MessageContent
      parseMessageVideoNote = A.withObject "MessageVideoNote" $ \o -> do
        video_note_ <- o A..:?  "video_note"
        is_viewed_  <- o A..:?  "is_viewed"
        is_secret_  <- o A..:?  "is_secret"
        pure $ MessageVideoNote
          { video_note = video_note_
          , is_viewed  = is_viewed_
          , is_secret  = is_secret_
          }
      parseMessageVoiceNote :: A.Value -> AT.Parser MessageContent
      parseMessageVoiceNote = A.withObject "MessageVoiceNote" $ \o -> do
        voice_note_  <- o A..:?  "voice_note"
        caption_     <- o A..:?  "caption"
        is_listened_ <- o A..:?  "is_listened"
        pure $ MessageVoiceNote
          { voice_note  = voice_note_
          , caption     = caption_
          , is_listened = is_listened_
          }
      parseMessageLiveLocation :: A.Value -> AT.Parser MessageContent
      parseMessageLiveLocation = A.withObject "MessageLiveLocation" $ \o -> do
        location_   <- o A..:?  "location"
        expires_in_ <- o A..:?  "expires_in"
        pure $ MessageLiveLocation
          { location   = location_
          , expires_in = expires_in_
          }
      parseMessageLocation :: A.Value -> AT.Parser MessageContent
      parseMessageLocation = A.withObject "MessageLocation" $ \o -> do
        _location_ <- o A..:?  "location"
        pure $ MessageLocation
          { _location = _location_
          }
      parseMessageVenue :: A.Value -> AT.Parser MessageContent
      parseMessageVenue = A.withObject "MessageVenue" $ \o -> do
        venue_ <- o A..:?  "venue"
        pure $ MessageVenue
          { venue = venue_
          }
      parseMessageContact :: A.Value -> AT.Parser MessageContent
      parseMessageContact = A.withObject "MessageContact" $ \o -> do
        contact_ <- o A..:?  "contact"
        pure $ MessageContact
          { contact = contact_
          }
      parseMessageAnimatedEmoji :: A.Value -> AT.Parser MessageContent
      parseMessageAnimatedEmoji = A.withObject "MessageAnimatedEmoji" $ \o -> do
        animated_emoji_ <- o A..:?  "animated_emoji"
        emoji_          <- o A..:?  "emoji"
        pure $ MessageAnimatedEmoji
          { animated_emoji = animated_emoji_
          , emoji          = emoji_
          }
      parseMessageDice :: A.Value -> AT.Parser MessageContent
      parseMessageDice = A.withObject "MessageDice" $ \o -> do
        initial_state_                  <- o A..:?  "initial_state"
        final_state_                    <- o A..:?  "final_state"
        emoji_                          <- o A..:?  "emoji"
        value_                          <- o A..:?  "value"
        success_animation_frame_number_ <- o A..:?  "success_animation_frame_number"
        pure $ MessageDice
          { initial_state                  = initial_state_
          , final_state                    = final_state_
          , emoji                          = emoji_
          , value                          = value_
          , success_animation_frame_number = success_animation_frame_number_
          }
      parseMessageGame :: A.Value -> AT.Parser MessageContent
      parseMessageGame = A.withObject "MessageGame" $ \o -> do
        game_ <- o A..:?  "game"
        pure $ MessageGame
          { game = game_
          }
      parseMessagePoll :: A.Value -> AT.Parser MessageContent
      parseMessagePoll = A.withObject "MessagePoll" $ \o -> do
        poll_           <- o A..:?  "poll"
        description_    <- o A..:?  "description"
        _media_         <- o A..:?  "media"
        can_add_option_ <- o A..:?  "can_add_option"
        pure $ MessagePoll
          { poll           = poll_
          , description    = description_
          , _media         = _media_
          , can_add_option = can_add_option_
          }
      parseMessageStakeDice :: A.Value -> AT.Parser MessageContent
      parseMessageStakeDice = A.withObject "MessageStakeDice" $ \o -> do
        initial_state_     <- o A..:?  "initial_state"
        final_state_       <- o A..:?  "final_state"
        value_             <- o A..:?  "value"
        stake_gram_amount_ <- o A..:?  "stake_gram_amount"
        prize_gram_amount_ <- o A..:?  "prize_gram_amount"
        pure $ MessageStakeDice
          { initial_state     = initial_state_
          , final_state       = final_state_
          , value             = value_
          , stake_gram_amount = stake_gram_amount_
          , prize_gram_amount = prize_gram_amount_
          }
      parseMessageStory :: A.Value -> AT.Parser MessageContent
      parseMessageStory = A.withObject "MessageStory" $ \o -> do
        story_poster_chat_id_ <- o A..:?  "story_poster_chat_id"
        story_id_             <- o A..:?  "story_id"
        via_mention_          <- o A..:?  "via_mention"
        pure $ MessageStory
          { story_poster_chat_id = story_poster_chat_id_
          , story_id             = story_id_
          , via_mention          = via_mention_
          }
      parseMessageWidget :: A.Value -> AT.Parser MessageContent
      parseMessageWidget = A.withObject "MessageWidget" $ \o -> do
        width_                       <- o A..:?                       "width"
        height_                      <- o A..:?                       "height"
        html_                        <- o A..:?                       "html"
        public_data_                 <- o A..:?                       "public_data"
        chat_data_                   <- o A..:?                       "chat_data"
        widget_id_                   <- fmap I.readInt64 <$> o A..:?  "widget_id"
        caption_                     <- o A..:?                       "caption"
        show_caption_above_media_    <- o A..:?                       "show_caption_above_media"
        is_copy_                     <- o A..:?                       "is_copy"
        can_send_queries_            <- o A..:?                       "can_send_queries"
        can_send_background_queries_ <- o A..:?                       "can_send_background_queries"
        pure $ MessageWidget
          { width                       = width_
          , height                      = height_
          , html                        = html_
          , public_data                 = public_data_
          , chat_data                   = chat_data_
          , widget_id                   = widget_id_
          , caption                     = caption_
          , show_caption_above_media    = show_caption_above_media_
          , is_copy                     = is_copy_
          , can_send_queries            = can_send_queries_
          , can_send_background_queries = can_send_background_queries_
          }
      parseMessageChecklist :: A.Value -> AT.Parser MessageContent
      parseMessageChecklist = A.withObject "MessageChecklist" $ \o -> do
        list_ <- o A..:?  "list"
        pure $ MessageChecklist
          { list = list_
          }
      parseMessageInvoice :: A.Value -> AT.Parser MessageContent
      parseMessageInvoice = A.withObject "MessageInvoice" $ \o -> do
        product_info_          <- o A..:?  "product_info"
        currency_              <- o A..:?  "currency"
        total_amount_          <- o A..:?  "total_amount"
        start_parameter_       <- o A..:?  "start_parameter"
        is_test_               <- o A..:?  "is_test"
        need_shipping_address_ <- o A..:?  "need_shipping_address"
        receipt_message_id_    <- o A..:?  "receipt_message_id"
        paid_media_            <- o A..:?  "paid_media"
        paid_media_caption_    <- o A..:?  "paid_media_caption"
        pure $ MessageInvoice
          { product_info          = product_info_
          , currency              = currency_
          , total_amount          = total_amount_
          , start_parameter       = start_parameter_
          , is_test               = is_test_
          , need_shipping_address = need_shipping_address_
          , receipt_message_id    = receipt_message_id_
          , paid_media            = paid_media_
          , paid_media_caption    = paid_media_caption_
          }
      parseMessageCall :: A.Value -> AT.Parser MessageContent
      parseMessageCall = A.withObject "MessageCall" $ \o -> do
        unique_id_      <- fmap I.readInt64 <$> o A..:?  "unique_id"
        is_video_       <- o A..:?                       "is_video"
        discard_reason_ <- o A..:?                       "discard_reason"
        duration_       <- o A..:?                       "duration"
        pure $ MessageCall
          { unique_id      = unique_id_
          , is_video       = is_video_
          , discard_reason = discard_reason_
          , duration       = duration_
          }
      parseMessageGroupCall :: A.Value -> AT.Parser MessageContent
      parseMessageGroupCall = A.withObject "MessageGroupCall" $ \o -> do
        unique_id_             <- fmap I.readInt64 <$> o A..:?  "unique_id"
        is_active_             <- o A..:?                       "is_active"
        was_missed_            <- o A..:?                       "was_missed"
        is_video_              <- o A..:?                       "is_video"
        duration_              <- o A..:?                       "duration"
        other_participant_ids_ <- o A..:?                       "other_participant_ids"
        pure $ MessageGroupCall
          { unique_id             = unique_id_
          , is_active             = is_active_
          , was_missed            = was_missed_
          , is_video              = is_video_
          , duration              = duration_
          , other_participant_ids = other_participant_ids_
          }
      parseMessageVideoChatScheduled :: A.Value -> AT.Parser MessageContent
      parseMessageVideoChatScheduled = A.withObject "MessageVideoChatScheduled" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        start_date_    <- o A..:?  "start_date"
        pure $ MessageVideoChatScheduled
          { group_call_id = group_call_id_
          , start_date    = start_date_
          }
      parseMessageVideoChatStarted :: A.Value -> AT.Parser MessageContent
      parseMessageVideoChatStarted = A.withObject "MessageVideoChatStarted" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        pure $ MessageVideoChatStarted
          { group_call_id = group_call_id_
          }
      parseMessageVideoChatEnded :: A.Value -> AT.Parser MessageContent
      parseMessageVideoChatEnded = A.withObject "MessageVideoChatEnded" $ \o -> do
        duration_ <- o A..:?  "duration"
        pure $ MessageVideoChatEnded
          { duration = duration_
          }
      parseMessageInviteVideoChatParticipants :: A.Value -> AT.Parser MessageContent
      parseMessageInviteVideoChatParticipants = A.withObject "MessageInviteVideoChatParticipants" $ \o -> do
        group_call_id_ <- o A..:?  "group_call_id"
        user_ids_      <- o A..:?  "user_ids"
        pure $ MessageInviteVideoChatParticipants
          { group_call_id = group_call_id_
          , user_ids      = user_ids_
          }
      parseMessagePollOptionAdded :: A.Value -> AT.Parser MessageContent
      parseMessagePollOptionAdded = A.withObject "MessagePollOptionAdded" $ \o -> do
        poll_message_id_ <- o A..:?  "poll_message_id"
        option_id_       <- o A..:?  "option_id"
        text_            <- o A..:?  "text"
        pure $ MessagePollOptionAdded
          { poll_message_id = poll_message_id_
          , option_id       = option_id_
          , text            = text_
          }
      parseMessagePollOptionDeleted :: A.Value -> AT.Parser MessageContent
      parseMessagePollOptionDeleted = A.withObject "MessagePollOptionDeleted" $ \o -> do
        poll_message_id_ <- o A..:?  "poll_message_id"
        option_id_       <- o A..:?  "option_id"
        text_            <- o A..:?  "text"
        pure $ MessagePollOptionDeleted
          { poll_message_id = poll_message_id_
          , option_id       = option_id_
          , text            = text_
          }
      parseMessageBasicGroupChatCreate :: A.Value -> AT.Parser MessageContent
      parseMessageBasicGroupChatCreate = A.withObject "MessageBasicGroupChatCreate" $ \o -> do
        title_           <- o A..:?  "title"
        member_user_ids_ <- o A..:?  "member_user_ids"
        pure $ MessageBasicGroupChatCreate
          { title           = title_
          , member_user_ids = member_user_ids_
          }
      parseMessageSupergroupChatCreate :: A.Value -> AT.Parser MessageContent
      parseMessageSupergroupChatCreate = A.withObject "MessageSupergroupChatCreate" $ \o -> do
        title_ <- o A..:?  "title"
        pure $ MessageSupergroupChatCreate
          { title = title_
          }
      parseMessageChatChangeTitle :: A.Value -> AT.Parser MessageContent
      parseMessageChatChangeTitle = A.withObject "MessageChatChangeTitle" $ \o -> do
        title_ <- o A..:?  "title"
        pure $ MessageChatChangeTitle
          { title = title_
          }
      parseMessageChatChangePhoto :: A.Value -> AT.Parser MessageContent
      parseMessageChatChangePhoto = A.withObject "MessageChatChangePhoto" $ \o -> do
        _photo_ <- o A..:?  "photo"
        pure $ MessageChatChangePhoto
          { _photo = _photo_
          }
      parseMessageChatOwnerLeft :: A.Value -> AT.Parser MessageContent
      parseMessageChatOwnerLeft = A.withObject "MessageChatOwnerLeft" $ \o -> do
        new_owner_user_id_ <- o A..:?  "new_owner_user_id"
        pure $ MessageChatOwnerLeft
          { new_owner_user_id = new_owner_user_id_
          }
      parseMessageChatOwnerChanged :: A.Value -> AT.Parser MessageContent
      parseMessageChatOwnerChanged = A.withObject "MessageChatOwnerChanged" $ \o -> do
        new_owner_user_id_ <- o A..:?  "new_owner_user_id"
        pure $ MessageChatOwnerChanged
          { new_owner_user_id = new_owner_user_id_
          }
      parseMessageChatHasProtectedContentToggled :: A.Value -> AT.Parser MessageContent
      parseMessageChatHasProtectedContentToggled = A.withObject "MessageChatHasProtectedContentToggled" $ \o -> do
        request_message_id_        <- o A..:?  "request_message_id"
        old_has_protected_content_ <- o A..:?  "old_has_protected_content"
        new_has_protected_content_ <- o A..:?  "new_has_protected_content"
        pure $ MessageChatHasProtectedContentToggled
          { request_message_id        = request_message_id_
          , old_has_protected_content = old_has_protected_content_
          , new_has_protected_content = new_has_protected_content_
          }
      parseMessageChatHasProtectedContentDisableRequested :: A.Value -> AT.Parser MessageContent
      parseMessageChatHasProtectedContentDisableRequested = A.withObject "MessageChatHasProtectedContentDisableRequested" $ \o -> do
        is_expired_ <- o A..:?  "is_expired"
        pure $ MessageChatHasProtectedContentDisableRequested
          { is_expired = is_expired_
          }
      parseMessageChatAddMembers :: A.Value -> AT.Parser MessageContent
      parseMessageChatAddMembers = A.withObject "MessageChatAddMembers" $ \o -> do
        member_user_ids_ <- o A..:?  "member_user_ids"
        pure $ MessageChatAddMembers
          { member_user_ids = member_user_ids_
          }
      parseMessageChatJoinFromCommunity :: A.Value -> AT.Parser MessageContent
      parseMessageChatJoinFromCommunity = A.withObject "MessageChatJoinFromCommunity" $ \o -> do
        community_id_ <- o A..:?  "community_id"
        pure $ MessageChatJoinFromCommunity
          { community_id = community_id_
          }
      parseMessageChatDeleteMember :: A.Value -> AT.Parser MessageContent
      parseMessageChatDeleteMember = A.withObject "MessageChatDeleteMember" $ \o -> do
        user_id_ <- o A..:?  "user_id"
        pure $ MessageChatDeleteMember
          { user_id = user_id_
          }
      parseMessageChatAddedToCommunity :: A.Value -> AT.Parser MessageContent
      parseMessageChatAddedToCommunity = A.withObject "MessageChatAddedToCommunity" $ \o -> do
        community_id_ <- o A..:?  "community_id"
        pure $ MessageChatAddedToCommunity
          { community_id = community_id_
          }
      parseMessageChatUpgradeTo :: A.Value -> AT.Parser MessageContent
      parseMessageChatUpgradeTo = A.withObject "MessageChatUpgradeTo" $ \o -> do
        supergroup_id_ <- o A..:?  "supergroup_id"
        pure $ MessageChatUpgradeTo
          { supergroup_id = supergroup_id_
          }
      parseMessageChatUpgradeFrom :: A.Value -> AT.Parser MessageContent
      parseMessageChatUpgradeFrom = A.withObject "MessageChatUpgradeFrom" $ \o -> do
        title_          <- o A..:?  "title"
        basic_group_id_ <- o A..:?  "basic_group_id"
        pure $ MessageChatUpgradeFrom
          { title          = title_
          , basic_group_id = basic_group_id_
          }
      parseMessagePinMessage :: A.Value -> AT.Parser MessageContent
      parseMessagePinMessage = A.withObject "MessagePinMessage" $ \o -> do
        message_id_ <- o A..:?  "message_id"
        pure $ MessagePinMessage
          { message_id = message_id_
          }
      parseMessageChatSetBackground :: A.Value -> AT.Parser MessageContent
      parseMessageChatSetBackground = A.withObject "MessageChatSetBackground" $ \o -> do
        old_background_message_id_ <- o A..:?  "old_background_message_id"
        background_                <- o A..:?  "background"
        only_for_self_             <- o A..:?  "only_for_self"
        pure $ MessageChatSetBackground
          { old_background_message_id = old_background_message_id_
          , background                = background_
          , only_for_self             = only_for_self_
          }
      parseMessageChatSetTheme :: A.Value -> AT.Parser MessageContent
      parseMessageChatSetTheme = A.withObject "MessageChatSetTheme" $ \o -> do
        theme_ <- o A..:?  "theme"
        pure $ MessageChatSetTheme
          { theme = theme_
          }
      parseMessageChatSetMessageAutoDeleteTime :: A.Value -> AT.Parser MessageContent
      parseMessageChatSetMessageAutoDeleteTime = A.withObject "MessageChatSetMessageAutoDeleteTime" $ \o -> do
        message_auto_delete_time_ <- o A..:?  "message_auto_delete_time"
        from_user_id_             <- o A..:?  "from_user_id"
        pure $ MessageChatSetMessageAutoDeleteTime
          { message_auto_delete_time = message_auto_delete_time_
          , from_user_id             = from_user_id_
          }
      parseMessageChatBoost :: A.Value -> AT.Parser MessageContent
      parseMessageChatBoost = A.withObject "MessageChatBoost" $ \o -> do
        boost_count_ <- o A..:?  "boost_count"
        pure $ MessageChatBoost
          { boost_count = boost_count_
          }
      parseMessageForumTopicCreated :: A.Value -> AT.Parser MessageContent
      parseMessageForumTopicCreated = A.withObject "MessageForumTopicCreated" $ \o -> do
        name_             <- o A..:?  "name"
        is_name_implicit_ <- o A..:?  "is_name_implicit"
        icon_             <- o A..:?  "icon"
        pure $ MessageForumTopicCreated
          { name             = name_
          , is_name_implicit = is_name_implicit_
          , icon             = icon_
          }
      parseMessageForumTopicEdited :: A.Value -> AT.Parser MessageContent
      parseMessageForumTopicEdited = A.withObject "MessageForumTopicEdited" $ \o -> do
        name_                      <- o A..:?                       "name"
        edit_icon_custom_emoji_id_ <- o A..:?                       "edit_icon_custom_emoji_id"
        icon_custom_emoji_id_      <- fmap I.readInt64 <$> o A..:?  "icon_custom_emoji_id"
        pure $ MessageForumTopicEdited
          { name                      = name_
          , edit_icon_custom_emoji_id = edit_icon_custom_emoji_id_
          , icon_custom_emoji_id      = icon_custom_emoji_id_
          }
      parseMessageForumTopicIsClosedToggled :: A.Value -> AT.Parser MessageContent
      parseMessageForumTopicIsClosedToggled = A.withObject "MessageForumTopicIsClosedToggled" $ \o -> do
        is_closed_ <- o A..:?  "is_closed"
        pure $ MessageForumTopicIsClosedToggled
          { is_closed = is_closed_
          }
      parseMessageForumTopicIsHiddenToggled :: A.Value -> AT.Parser MessageContent
      parseMessageForumTopicIsHiddenToggled = A.withObject "MessageForumTopicIsHiddenToggled" $ \o -> do
        is_hidden_ <- o A..:?  "is_hidden"
        pure $ MessageForumTopicIsHiddenToggled
          { is_hidden = is_hidden_
          }
      parseMessageSuggestProfilePhoto :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestProfilePhoto = A.withObject "MessageSuggestProfilePhoto" $ \o -> do
        _photo_ <- o A..:?  "photo"
        pure $ MessageSuggestProfilePhoto
          { _photo = _photo_
          }
      parseMessageSuggestBirthdate :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestBirthdate = A.withObject "MessageSuggestBirthdate" $ \o -> do
        birthdate_ <- o A..:?  "birthdate"
        pure $ MessageSuggestBirthdate
          { birthdate = birthdate_
          }
      parseMessageCustomServiceAction :: A.Value -> AT.Parser MessageContent
      parseMessageCustomServiceAction = A.withObject "MessageCustomServiceAction" $ \o -> do
        _text_ <- o A..:?  "text"
        pure $ MessageCustomServiceAction
          { _text = _text_
          }
      parseMessageGameScore :: A.Value -> AT.Parser MessageContent
      parseMessageGameScore = A.withObject "MessageGameScore" $ \o -> do
        game_message_id_ <- o A..:?                       "game_message_id"
        game_id_         <- fmap I.readInt64 <$> o A..:?  "game_id"
        score_           <- o A..:?                       "score"
        pure $ MessageGameScore
          { game_message_id = game_message_id_
          , game_id         = game_id_
          , score           = score_
          }
      parseMessageManagedBotCreated :: A.Value -> AT.Parser MessageContent
      parseMessageManagedBotCreated = A.withObject "MessageManagedBotCreated" $ \o -> do
        bot_user_id_         <- o A..:?  "bot_user_id"
        manager_bot_user_id_ <- o A..:?  "manager_bot_user_id"
        pure $ MessageManagedBotCreated
          { bot_user_id         = bot_user_id_
          , manager_bot_user_id = manager_bot_user_id_
          }
      parseMessageBotInvite :: A.Value -> AT.Parser MessageContent
      parseMessageBotInvite = A.withObject "MessageBotInvite" $ \o -> do
        inviter_user_id_ <- o A..:?  "inviter_user_id"
        pure $ MessageBotInvite
          { inviter_user_id = inviter_user_id_
          }
      parseMessagePaymentSuccessful :: A.Value -> AT.Parser MessageContent
      parseMessagePaymentSuccessful = A.withObject "MessagePaymentSuccessful" $ \o -> do
        invoice_chat_id_         <- o A..:?  "invoice_chat_id"
        invoice_message_id_      <- o A..:?  "invoice_message_id"
        currency_                <- o A..:?  "currency"
        total_amount_            <- o A..:?  "total_amount"
        subscription_until_date_ <- o A..:?  "subscription_until_date"
        is_recurring_            <- o A..:?  "is_recurring"
        is_first_recurring_      <- o A..:?  "is_first_recurring"
        invoice_name_            <- o A..:?  "invoice_name"
        pure $ MessagePaymentSuccessful
          { invoice_chat_id         = invoice_chat_id_
          , invoice_message_id      = invoice_message_id_
          , currency                = currency_
          , total_amount            = total_amount_
          , subscription_until_date = subscription_until_date_
          , is_recurring            = is_recurring_
          , is_first_recurring      = is_first_recurring_
          , invoice_name            = invoice_name_
          }
      parseMessagePaymentSuccessfulBot :: A.Value -> AT.Parser MessageContent
      parseMessagePaymentSuccessfulBot = A.withObject "MessagePaymentSuccessfulBot" $ \o -> do
        currency_                   <- o A..:?                       "currency"
        total_amount_               <- o A..:?                       "total_amount"
        subscription_until_date_    <- o A..:?                       "subscription_until_date"
        is_recurring_               <- o A..:?                       "is_recurring"
        is_first_recurring_         <- o A..:?                       "is_first_recurring"
        invoice_payload_            <- fmap I.readBytes <$> o A..:?  "invoice_payload"
        shipping_option_id_         <- o A..:?                       "shipping_option_id"
        order_info_                 <- o A..:?                       "order_info"
        telegram_payment_charge_id_ <- o A..:?                       "telegram_payment_charge_id"
        provider_payment_charge_id_ <- o A..:?                       "provider_payment_charge_id"
        pure $ MessagePaymentSuccessfulBot
          { currency                   = currency_
          , total_amount               = total_amount_
          , subscription_until_date    = subscription_until_date_
          , is_recurring               = is_recurring_
          , is_first_recurring         = is_first_recurring_
          , invoice_payload            = invoice_payload_
          , shipping_option_id         = shipping_option_id_
          , order_info                 = order_info_
          , telegram_payment_charge_id = telegram_payment_charge_id_
          , provider_payment_charge_id = provider_payment_charge_id_
          }
      parseMessagePaymentRefunded :: A.Value -> AT.Parser MessageContent
      parseMessagePaymentRefunded = A.withObject "MessagePaymentRefunded" $ \o -> do
        owner_id_                   <- o A..:?                       "owner_id"
        currency_                   <- o A..:?                       "currency"
        total_amount_               <- o A..:?                       "total_amount"
        invoice_payload_            <- fmap I.readBytes <$> o A..:?  "invoice_payload"
        telegram_payment_charge_id_ <- o A..:?                       "telegram_payment_charge_id"
        provider_payment_charge_id_ <- o A..:?                       "provider_payment_charge_id"
        pure $ MessagePaymentRefunded
          { owner_id                   = owner_id_
          , currency                   = currency_
          , total_amount               = total_amount_
          , invoice_payload            = invoice_payload_
          , telegram_payment_charge_id = telegram_payment_charge_id_
          , provider_payment_charge_id = provider_payment_charge_id_
          }
      parseMessageGiftedPremium :: A.Value -> AT.Parser MessageContent
      parseMessageGiftedPremium = A.withObject "MessageGiftedPremium" $ \o -> do
        gifter_user_id_        <- o A..:?                       "gifter_user_id"
        receiver_user_id_      <- o A..:?                       "receiver_user_id"
        text_                  <- o A..:?                       "text"
        currency_              <- o A..:?                       "currency"
        amount_                <- o A..:?                       "amount"
        cryptocurrency_        <- o A..:?                       "cryptocurrency"
        cryptocurrency_amount_ <- fmap I.readInt64 <$> o A..:?  "cryptocurrency_amount"
        month_count_           <- o A..:?                       "month_count"
        day_count_             <- o A..:?                       "day_count"
        sticker_               <- o A..:?                       "sticker"
        pure $ MessageGiftedPremium
          { gifter_user_id        = gifter_user_id_
          , receiver_user_id      = receiver_user_id_
          , text                  = text_
          , currency              = currency_
          , amount                = amount_
          , cryptocurrency        = cryptocurrency_
          , cryptocurrency_amount = cryptocurrency_amount_
          , month_count           = month_count_
          , day_count             = day_count_
          , sticker               = sticker_
          }
      parseMessagePremiumGiftCode :: A.Value -> AT.Parser MessageContent
      parseMessagePremiumGiftCode = A.withObject "MessagePremiumGiftCode" $ \o -> do
        creator_id_            <- o A..:?                       "creator_id"
        text_                  <- o A..:?                       "text"
        is_from_giveaway_      <- o A..:?                       "is_from_giveaway"
        is_unclaimed_          <- o A..:?                       "is_unclaimed"
        currency_              <- o A..:?                       "currency"
        amount_                <- o A..:?                       "amount"
        cryptocurrency_        <- o A..:?                       "cryptocurrency"
        cryptocurrency_amount_ <- fmap I.readInt64 <$> o A..:?  "cryptocurrency_amount"
        month_count_           <- o A..:?                       "month_count"
        day_count_             <- o A..:?                       "day_count"
        sticker_               <- o A..:?                       "sticker"
        code_                  <- o A..:?                       "code"
        pure $ MessagePremiumGiftCode
          { creator_id            = creator_id_
          , text                  = text_
          , is_from_giveaway      = is_from_giveaway_
          , is_unclaimed          = is_unclaimed_
          , currency              = currency_
          , amount                = amount_
          , cryptocurrency        = cryptocurrency_
          , cryptocurrency_amount = cryptocurrency_amount_
          , month_count           = month_count_
          , day_count             = day_count_
          , sticker               = sticker_
          , code                  = code_
          }
      parseMessageGiveawayCreated :: A.Value -> AT.Parser MessageContent
      parseMessageGiveawayCreated = A.withObject "MessageGiveawayCreated" $ \o -> do
        star_count_ <- o A..:?  "star_count"
        pure $ MessageGiveawayCreated
          { star_count = star_count_
          }
      parseMessageGiveaway :: A.Value -> AT.Parser MessageContent
      parseMessageGiveaway = A.withObject "MessageGiveaway" $ \o -> do
        parameters_   <- o A..:?  "parameters"
        winner_count_ <- o A..:?  "winner_count"
        prize_        <- o A..:?  "prize"
        sticker_      <- o A..:?  "sticker"
        pure $ MessageGiveaway
          { parameters   = parameters_
          , winner_count = winner_count_
          , prize        = prize_
          , sticker      = sticker_
          }
      parseMessageGiveawayCompleted :: A.Value -> AT.Parser MessageContent
      parseMessageGiveawayCompleted = A.withObject "MessageGiveawayCompleted" $ \o -> do
        giveaway_message_id_   <- o A..:?  "giveaway_message_id"
        winner_count_          <- o A..:?  "winner_count"
        is_star_giveaway_      <- o A..:?  "is_star_giveaway"
        unclaimed_prize_count_ <- o A..:?  "unclaimed_prize_count"
        pure $ MessageGiveawayCompleted
          { giveaway_message_id   = giveaway_message_id_
          , winner_count          = winner_count_
          , is_star_giveaway      = is_star_giveaway_
          , unclaimed_prize_count = unclaimed_prize_count_
          }
      parseMessageGiveawayWinners :: A.Value -> AT.Parser MessageContent
      parseMessageGiveawayWinners = A.withObject "MessageGiveawayWinners" $ \o -> do
        boosted_chat_id_               <- o A..:?  "boosted_chat_id"
        giveaway_message_id_           <- o A..:?  "giveaway_message_id"
        additional_chat_count_         <- o A..:?  "additional_chat_count"
        actual_winners_selection_date_ <- o A..:?  "actual_winners_selection_date"
        only_new_members_              <- o A..:?  "only_new_members"
        was_refunded_                  <- o A..:?  "was_refunded"
        prize_                         <- o A..:?  "prize"
        prize_description_             <- o A..:?  "prize_description"
        winner_count_                  <- o A..:?  "winner_count"
        winner_user_ids_               <- o A..:?  "winner_user_ids"
        unclaimed_prize_count_         <- o A..:?  "unclaimed_prize_count"
        pure $ MessageGiveawayWinners
          { boosted_chat_id               = boosted_chat_id_
          , giveaway_message_id           = giveaway_message_id_
          , additional_chat_count         = additional_chat_count_
          , actual_winners_selection_date = actual_winners_selection_date_
          , only_new_members              = only_new_members_
          , was_refunded                  = was_refunded_
          , prize                         = prize_
          , prize_description             = prize_description_
          , winner_count                  = winner_count_
          , winner_user_ids               = winner_user_ids_
          , unclaimed_prize_count         = unclaimed_prize_count_
          }
      parseMessageGiftedStars :: A.Value -> AT.Parser MessageContent
      parseMessageGiftedStars = A.withObject "MessageGiftedStars" $ \o -> do
        gifter_user_id_        <- o A..:?                       "gifter_user_id"
        receiver_user_id_      <- o A..:?                       "receiver_user_id"
        currency_              <- o A..:?                       "currency"
        amount_                <- o A..:?                       "amount"
        cryptocurrency_        <- o A..:?                       "cryptocurrency"
        cryptocurrency_amount_ <- fmap I.readInt64 <$> o A..:?  "cryptocurrency_amount"
        star_count_            <- o A..:?                       "star_count"
        transaction_id_        <- o A..:?                       "transaction_id"
        sticker_               <- o A..:?                       "sticker"
        pure $ MessageGiftedStars
          { gifter_user_id        = gifter_user_id_
          , receiver_user_id      = receiver_user_id_
          , currency              = currency_
          , amount                = amount_
          , cryptocurrency        = cryptocurrency_
          , cryptocurrency_amount = cryptocurrency_amount_
          , star_count            = star_count_
          , transaction_id        = transaction_id_
          , sticker               = sticker_
          }
      parseMessageGiftedGrams :: A.Value -> AT.Parser MessageContent
      parseMessageGiftedGrams = A.withObject "MessageGiftedGrams" $ \o -> do
        gifter_user_id_   <- o A..:?  "gifter_user_id"
        receiver_user_id_ <- o A..:?  "receiver_user_id"
        gram_amount_      <- o A..:?  "gram_amount"
        transaction_id_   <- o A..:?  "transaction_id"
        sticker_          <- o A..:?  "sticker"
        pure $ MessageGiftedGrams
          { gifter_user_id   = gifter_user_id_
          , receiver_user_id = receiver_user_id_
          , gram_amount      = gram_amount_
          , transaction_id   = transaction_id_
          , sticker          = sticker_
          }
      parseMessageGiveawayPrizeStars :: A.Value -> AT.Parser MessageContent
      parseMessageGiveawayPrizeStars = A.withObject "MessageGiveawayPrizeStars" $ \o -> do
        star_count_          <- o A..:?  "star_count"
        transaction_id_      <- o A..:?  "transaction_id"
        boosted_chat_id_     <- o A..:?  "boosted_chat_id"
        giveaway_message_id_ <- o A..:?  "giveaway_message_id"
        is_unclaimed_        <- o A..:?  "is_unclaimed"
        sticker_             <- o A..:?  "sticker"
        pure $ MessageGiveawayPrizeStars
          { star_count          = star_count_
          , transaction_id      = transaction_id_
          , boosted_chat_id     = boosted_chat_id_
          , giveaway_message_id = giveaway_message_id_
          , is_unclaimed        = is_unclaimed_
          , sticker             = sticker_
          }
      parseMessageTonWalletTransfer :: A.Value -> AT.Parser MessageContent
      parseMessageTonWalletTransfer = A.withObject "MessageTonWalletTransfer" $ \o -> do
        sender_user_id_        <- o A..:?                       "sender_user_id"
        transaction_id_        <- o A..:?                       "transaction_id"
        peer_address_          <- o A..:?                       "peer_address"
        _amount_               <- fmap I.readInt64 <$> o A..:?  "amount"
        comment_               <- o A..:?                       "comment"
        is_comment_encrypted_  <- o A..:?                       "is_comment_encrypted"
        on_ramp_provider_name_ <- o A..:?                       "on_ramp_provider_name"
        pure $ MessageTonWalletTransfer
          { sender_user_id        = sender_user_id_
          , transaction_id        = transaction_id_
          , peer_address          = peer_address_
          , _amount               = _amount_
          , comment               = comment_
          , is_comment_encrypted  = is_comment_encrypted_
          , on_ramp_provider_name = on_ramp_provider_name_
          }
      parseMessageTonConnectRequest :: A.Value -> AT.Parser MessageContent
      parseMessageTonConnectRequest = A.withObject "MessageTonConnectRequest" $ \o -> do
        session_id_ <- fmap I.readInt64 <$> o A..:?  "session_id"
        state_      <- o A..:?                       "state"
        dapp_name_  <- o A..:?                       "dapp_name"
        topic_      <- o A..:?                       "topic"
        trace_id_   <- o A..:?                       "trace_id"
        pure $ MessageTonConnectRequest
          { session_id = session_id_
          , state      = state_
          , dapp_name  = dapp_name_
          , topic      = topic_
          , trace_id   = trace_id_
          }
      parseMessageGift :: A.Value -> AT.Parser MessageContent
      parseMessageGift = A.withObject "MessageGift" $ \o -> do
        gift_                       <- o A..:?  "gift"
        sender_id_                  <- o A..:?  "sender_id"
        receiver_id_                <- o A..:?  "receiver_id"
        received_gift_id_           <- o A..:?  "received_gift_id"
        text_                       <- o A..:?  "text"
        unique_gift_number_         <- o A..:?  "unique_gift_number"
        sell_star_count_            <- o A..:?  "sell_star_count"
        prepaid_upgrade_star_count_ <- o A..:?  "prepaid_upgrade_star_count"
        is_upgrade_separate_        <- o A..:?  "is_upgrade_separate"
        is_from_auction_            <- o A..:?  "is_from_auction"
        is_private_                 <- o A..:?  "is_private"
        is_saved_                   <- o A..:?  "is_saved"
        is_prepaid_upgrade_         <- o A..:?  "is_prepaid_upgrade"
        can_be_upgraded_            <- o A..:?  "can_be_upgraded"
        can_be_deleted_             <- o A..:?  "can_be_deleted"
        was_converted_              <- o A..:?  "was_converted"
        was_upgraded_               <- o A..:?  "was_upgraded"
        was_refunded_               <- o A..:?  "was_refunded"
        upgraded_received_gift_id_  <- o A..:?  "upgraded_received_gift_id"
        prepaid_upgrade_hash_       <- o A..:?  "prepaid_upgrade_hash"
        pure $ MessageGift
          { gift                       = gift_
          , sender_id                  = sender_id_
          , receiver_id                = receiver_id_
          , received_gift_id           = received_gift_id_
          , text                       = text_
          , unique_gift_number         = unique_gift_number_
          , sell_star_count            = sell_star_count_
          , prepaid_upgrade_star_count = prepaid_upgrade_star_count_
          , is_upgrade_separate        = is_upgrade_separate_
          , is_from_auction            = is_from_auction_
          , is_private                 = is_private_
          , is_saved                   = is_saved_
          , is_prepaid_upgrade         = is_prepaid_upgrade_
          , can_be_upgraded            = can_be_upgraded_
          , can_be_deleted             = can_be_deleted_
          , was_converted              = was_converted_
          , was_upgraded               = was_upgraded_
          , was_refunded               = was_refunded_
          , upgraded_received_gift_id  = upgraded_received_gift_id_
          , prepaid_upgrade_hash       = prepaid_upgrade_hash_
          }
      parseMessageUpgradedGift :: A.Value -> AT.Parser MessageContent
      parseMessageUpgradedGift = A.withObject "MessageUpgradedGift" $ \o -> do
        _gift_                            <- o A..:?  "gift"
        sender_id_                        <- o A..:?  "sender_id"
        receiver_id_                      <- o A..:?  "receiver_id"
        origin_                           <- o A..:?  "origin"
        received_gift_id_                 <- o A..:?  "received_gift_id"
        text_                             <- o A..:?  "text"
        is_private_                       <- o A..:?  "is_private"
        is_saved_                         <- o A..:?  "is_saved"
        can_be_transferred_               <- o A..:?  "can_be_transferred"
        was_transferred_                  <- o A..:?  "was_transferred"
        transfer_star_count_              <- o A..:?  "transfer_star_count"
        drop_original_details_star_count_ <- o A..:?  "drop_original_details_star_count"
        next_transfer_date_               <- o A..:?  "next_transfer_date"
        next_resale_date_                 <- o A..:?  "next_resale_date"
        mint_date_                        <- o A..:?  "mint_date"
        craft_date_                       <- o A..:?  "craft_date"
        pure $ MessageUpgradedGift
          { _gift                            = _gift_
          , sender_id                        = sender_id_
          , receiver_id                      = receiver_id_
          , origin                           = origin_
          , received_gift_id                 = received_gift_id_
          , text                             = text_
          , is_private                       = is_private_
          , is_saved                         = is_saved_
          , can_be_transferred               = can_be_transferred_
          , was_transferred                  = was_transferred_
          , transfer_star_count              = transfer_star_count_
          , drop_original_details_star_count = drop_original_details_star_count_
          , next_transfer_date               = next_transfer_date_
          , next_resale_date                 = next_resale_date_
          , mint_date                        = mint_date_
          , craft_date                       = craft_date_
          }
      parseMessageRefundedUpgradedGift :: A.Value -> AT.Parser MessageContent
      parseMessageRefundedUpgradedGift = A.withObject "MessageRefundedUpgradedGift" $ \o -> do
        gift_        <- o A..:?  "gift"
        sender_id_   <- o A..:?  "sender_id"
        receiver_id_ <- o A..:?  "receiver_id"
        origin_      <- o A..:?  "origin"
        pure $ MessageRefundedUpgradedGift
          { gift        = gift_
          , sender_id   = sender_id_
          , receiver_id = receiver_id_
          , origin      = origin_
          }
      parseMessageUpgradedGiftPurchaseOffer :: A.Value -> AT.Parser MessageContent
      parseMessageUpgradedGiftPurchaseOffer = A.withObject "MessageUpgradedGiftPurchaseOffer" $ \o -> do
        _gift_           <- o A..:?  "gift"
        _state_          <- o A..:?  "state"
        price_           <- o A..:?  "price"
        expiration_date_ <- o A..:?  "expiration_date"
        pure $ MessageUpgradedGiftPurchaseOffer
          { _gift           = _gift_
          , _state          = _state_
          , price           = price_
          , expiration_date = expiration_date_
          }
      parseMessageUpgradedGiftPurchaseOfferRejected :: A.Value -> AT.Parser MessageContent
      parseMessageUpgradedGiftPurchaseOfferRejected = A.withObject "MessageUpgradedGiftPurchaseOfferRejected" $ \o -> do
        _gift_            <- o A..:?  "gift"
        price_            <- o A..:?  "price"
        offer_message_id_ <- o A..:?  "offer_message_id"
        was_expired_      <- o A..:?  "was_expired"
        pure $ MessageUpgradedGiftPurchaseOfferRejected
          { _gift            = _gift_
          , price            = price_
          , offer_message_id = offer_message_id_
          , was_expired      = was_expired_
          }
      parseMessageUpgradedGiftOnChainPurchaseOffer :: A.Value -> AT.Parser MessageContent
      parseMessageUpgradedGiftOnChainPurchaseOffer = A.withObject "MessageUpgradedGiftOnChainPurchaseOffer" $ \o -> do
        _gift_            <- o A..:?                       "gift"
        is_buyer_         <- o A..:?                       "is_buyer"
        __state_          <- o A..:?                       "state"
        offer_address_    <- o A..:?                       "offer_address"
        _gram_amount_     <- fmap I.readInt64 <$> o A..:?  "gram_amount"
        fee_basis_points_ <- o A..:?                       "fee_basis_points"
        expiration_date_  <- o A..:?                       "expiration_date"
        offer_message_id_ <- o A..:?                       "offer_message_id"
        pure $ MessageUpgradedGiftOnChainPurchaseOffer
          { _gift            = _gift_
          , is_buyer         = is_buyer_
          , __state          = __state_
          , offer_address    = offer_address_
          , _gram_amount     = _gram_amount_
          , fee_basis_points = fee_basis_points_
          , expiration_date  = expiration_date_
          , offer_message_id = offer_message_id_
          }
      parseMessagePaidMessagesRefunded :: A.Value -> AT.Parser MessageContent
      parseMessagePaidMessagesRefunded = A.withObject "MessagePaidMessagesRefunded" $ \o -> do
        message_count_ <- o A..:?  "message_count"
        star_count_    <- o A..:?  "star_count"
        pure $ MessagePaidMessagesRefunded
          { message_count = message_count_
          , star_count    = star_count_
          }
      parseMessagePaidMessagePriceChanged :: A.Value -> AT.Parser MessageContent
      parseMessagePaidMessagePriceChanged = A.withObject "MessagePaidMessagePriceChanged" $ \o -> do
        paid_message_star_count_ <- o A..:?  "paid_message_star_count"
        pure $ MessagePaidMessagePriceChanged
          { paid_message_star_count = paid_message_star_count_
          }
      parseMessageDirectMessagePriceChanged :: A.Value -> AT.Parser MessageContent
      parseMessageDirectMessagePriceChanged = A.withObject "MessageDirectMessagePriceChanged" $ \o -> do
        is_enabled_              <- o A..:?  "is_enabled"
        paid_message_star_count_ <- o A..:?  "paid_message_star_count"
        pure $ MessageDirectMessagePriceChanged
          { is_enabled              = is_enabled_
          , paid_message_star_count = paid_message_star_count_
          }
      parseMessageChecklistTasksDone :: A.Value -> AT.Parser MessageContent
      parseMessageChecklistTasksDone = A.withObject "MessageChecklistTasksDone" $ \o -> do
        checklist_message_id_        <- o A..:?  "checklist_message_id"
        marked_as_done_task_ids_     <- o A..:?  "marked_as_done_task_ids"
        marked_as_not_done_task_ids_ <- o A..:?  "marked_as_not_done_task_ids"
        pure $ MessageChecklistTasksDone
          { checklist_message_id        = checklist_message_id_
          , marked_as_done_task_ids     = marked_as_done_task_ids_
          , marked_as_not_done_task_ids = marked_as_not_done_task_ids_
          }
      parseMessageChecklistTasksAdded :: A.Value -> AT.Parser MessageContent
      parseMessageChecklistTasksAdded = A.withObject "MessageChecklistTasksAdded" $ \o -> do
        checklist_message_id_ <- o A..:?  "checklist_message_id"
        tasks_                <- o A..:?  "tasks"
        pure $ MessageChecklistTasksAdded
          { checklist_message_id = checklist_message_id_
          , tasks                = tasks_
          }
      parseMessageSuggestedPostApprovalFailed :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestedPostApprovalFailed = A.withObject "MessageSuggestedPostApprovalFailed" $ \o -> do
        suggested_post_message_id_ <- o A..:?  "suggested_post_message_id"
        _price_                    <- o A..:?  "price"
        pure $ MessageSuggestedPostApprovalFailed
          { suggested_post_message_id = suggested_post_message_id_
          , _price                    = _price_
          }
      parseMessageSuggestedPostApproved :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestedPostApproved = A.withObject "MessageSuggestedPostApproved" $ \o -> do
        suggested_post_message_id_ <- o A..:?  "suggested_post_message_id"
        _price_                    <- o A..:?  "price"
        send_date_                 <- o A..:?  "send_date"
        pure $ MessageSuggestedPostApproved
          { suggested_post_message_id = suggested_post_message_id_
          , _price                    = _price_
          , send_date                 = send_date_
          }
      parseMessageSuggestedPostDeclined :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestedPostDeclined = A.withObject "MessageSuggestedPostDeclined" $ \o -> do
        suggested_post_message_id_ <- o A..:?  "suggested_post_message_id"
        comment_                   <- o A..:?  "comment"
        pure $ MessageSuggestedPostDeclined
          { suggested_post_message_id = suggested_post_message_id_
          , comment                   = comment_
          }
      parseMessageSuggestedPostPaid :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestedPostPaid = A.withObject "MessageSuggestedPostPaid" $ \o -> do
        suggested_post_message_id_ <- o A..:?  "suggested_post_message_id"
        star_amount_               <- o A..:?  "star_amount"
        gram_amount_               <- o A..:?  "gram_amount"
        pure $ MessageSuggestedPostPaid
          { suggested_post_message_id = suggested_post_message_id_
          , star_amount               = star_amount_
          , gram_amount               = gram_amount_
          }
      parseMessageSuggestedPostRefunded :: A.Value -> AT.Parser MessageContent
      parseMessageSuggestedPostRefunded = A.withObject "MessageSuggestedPostRefunded" $ \o -> do
        suggested_post_message_id_ <- o A..:?  "suggested_post_message_id"
        reason_                    <- o A..:?  "reason"
        pure $ MessageSuggestedPostRefunded
          { suggested_post_message_id = suggested_post_message_id_
          , reason                    = reason_
          }
      parseMessageUsersShared :: A.Value -> AT.Parser MessageContent
      parseMessageUsersShared = A.withObject "MessageUsersShared" $ \o -> do
        users_     <- o A..:?  "users"
        button_id_ <- o A..:?  "button_id"
        pure $ MessageUsersShared
          { users     = users_
          , button_id = button_id_
          }
      parseMessageChatShared :: A.Value -> AT.Parser MessageContent
      parseMessageChatShared = A.withObject "MessageChatShared" $ \o -> do
        chat_      <- o A..:?  "chat"
        button_id_ <- o A..:?  "button_id"
        pure $ MessageChatShared
          { chat      = chat_
          , button_id = button_id_
          }
      parseMessageBotWriteAccessAllowed :: A.Value -> AT.Parser MessageContent
      parseMessageBotWriteAccessAllowed = A.withObject "MessageBotWriteAccessAllowed" $ \o -> do
        _reason_ <- o A..:?  "reason"
        pure $ MessageBotWriteAccessAllowed
          { _reason = _reason_
          }
      parseMessageWebAppDataSent :: A.Value -> AT.Parser MessageContent
      parseMessageWebAppDataSent = A.withObject "MessageWebAppDataSent" $ \o -> do
        button_text_ <- o A..:?  "button_text"
        pure $ MessageWebAppDataSent
          { button_text = button_text_
          }
      parseMessageWebAppDataReceived :: A.Value -> AT.Parser MessageContent
      parseMessageWebAppDataReceived = A.withObject "MessageWebAppDataReceived" $ \o -> do
        button_text_ <- o A..:?  "button_text"
        _data_       <- o A..:?  "data"
        pure $ MessageWebAppDataReceived
          { button_text = button_text_
          , _data       = _data_
          }
      parseMessagePassportDataSent :: A.Value -> AT.Parser MessageContent
      parseMessagePassportDataSent = A.withObject "MessagePassportDataSent" $ \o -> do
        types_ <- o A..:?  "types"
        pure $ MessagePassportDataSent
          { types = types_
          }
      parseMessagePassportDataReceived :: A.Value -> AT.Parser MessageContent
      parseMessagePassportDataReceived = A.withObject "MessagePassportDataReceived" $ \o -> do
        elements_    <- o A..:?  "elements"
        credentials_ <- o A..:?  "credentials"
        pure $ MessagePassportDataReceived
          { elements    = elements_
          , credentials = credentials_
          }
      parseMessageProximityAlertTriggered :: A.Value -> AT.Parser MessageContent
      parseMessageProximityAlertTriggered = A.withObject "MessageProximityAlertTriggered" $ \o -> do
        traveler_id_ <- o A..:?  "traveler_id"
        watcher_id_  <- o A..:?  "watcher_id"
        distance_    <- o A..:?  "distance"
        pure $ MessageProximityAlertTriggered
          { traveler_id = traveler_id_
          , watcher_id  = watcher_id_
          , distance    = distance_
          }
  parseJSON _ = mempty

