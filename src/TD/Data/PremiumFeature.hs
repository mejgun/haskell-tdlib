module TD.Data.PremiumFeature
  (PremiumFeature(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Describes a feature available to Premium users
data PremiumFeature
  = PremiumFeatureIncreasedLimits -- ^ Increased limits
  | PremiumFeatureIncreasedUploadFileSize -- ^ Increased maximum upload file size
  | PremiumFeatureImprovedDownloadSpeed -- ^ Improved download speed
  | PremiumFeatureVoiceRecognition -- ^ The ability to convert voice notes to text
  | PremiumFeatureDisabledAds -- ^ Disabled ads
  | PremiumFeatureUniqueReactions -- ^ Allowed to use more reactions
  | PremiumFeatureUniqueStickers -- ^ Allowed to use premium stickers with unique effects
  | PremiumFeatureCustomEmoji -- ^ Allowed to use custom emoji stickers in message texts and captions
  | PremiumFeatureAdvancedChatManagement -- ^ Ability to change the position of the main chat list, archive and mute all new chats from non-contacts, and completely disable notifications about the user's contacts joining Telegram
  | PremiumFeatureProfileBadge -- ^ A badge in the user's profile
  | PremiumFeatureEmojiStatus -- ^ The ability to show an emoji status along with the user's name
  | PremiumFeatureAnimatedProfilePhoto -- ^ Profile photo animation on message and chat screens
  | PremiumFeatureForumTopicIcon -- ^ The ability to set a custom emoji as a forum topic icon
  | PremiumFeatureAppIcons -- ^ Allowed to set premium application icons
  | PremiumFeatureRealTimeChatTranslation -- ^ Allowed to translate chat messages in real time
  | PremiumFeatureUpgradedStories -- ^ Allowed to use many additional features for stories
  | PremiumFeatureChatBoost -- ^ The ability to boost chats
  | PremiumFeatureAccentColor -- ^ The ability to choose an accent color for replies and the user profile
  | PremiumFeatureBackgroundForBoth -- ^ The ability to set a private chat background for both users
  | PremiumFeatureSavedMessagesTags -- ^ The ability to use tags in Saved Messages
  | PremiumFeatureMessagePrivacy -- ^ The ability to disallow incoming voice and video note messages in private chats using setUserPrivacySettingRules with userPrivacySettingAllowPrivateVoiceAndVideoNoteMessages and to restrict incoming messages from non-contacts using setNewChatPrivacySettings
  | PremiumFeatureLastSeenTimes -- ^ The ability to view last seen and read times of other users even if they can't view last seen or read time for the current user
  | PremiumFeatureBusiness -- ^ The ability to use Business features
  | PremiumFeatureMessageEffects -- ^ The ability to use all available message effects
  | PremiumFeatureChecklists -- ^ The ability to create and use checklist messages
  | PremiumFeaturePaidMessages -- ^ The ability to require a payment for incoming messages in new chats
  | PremiumFeatureProtectPrivateChatContent -- ^ The ability to enable content protection in private chats
  | PremiumFeatureTextComposition -- ^ The ability to compose text with AI
  | PremiumFeatureRichMessages -- ^ The ability to send rich messages
  deriving (Eq, Show)

instance I.ShortShow PremiumFeature where
  shortShow PremiumFeatureIncreasedLimits
      = "PremiumFeatureIncreasedLimits"
  shortShow PremiumFeatureIncreasedUploadFileSize
      = "PremiumFeatureIncreasedUploadFileSize"
  shortShow PremiumFeatureImprovedDownloadSpeed
      = "PremiumFeatureImprovedDownloadSpeed"
  shortShow PremiumFeatureVoiceRecognition
      = "PremiumFeatureVoiceRecognition"
  shortShow PremiumFeatureDisabledAds
      = "PremiumFeatureDisabledAds"
  shortShow PremiumFeatureUniqueReactions
      = "PremiumFeatureUniqueReactions"
  shortShow PremiumFeatureUniqueStickers
      = "PremiumFeatureUniqueStickers"
  shortShow PremiumFeatureCustomEmoji
      = "PremiumFeatureCustomEmoji"
  shortShow PremiumFeatureAdvancedChatManagement
      = "PremiumFeatureAdvancedChatManagement"
  shortShow PremiumFeatureProfileBadge
      = "PremiumFeatureProfileBadge"
  shortShow PremiumFeatureEmojiStatus
      = "PremiumFeatureEmojiStatus"
  shortShow PremiumFeatureAnimatedProfilePhoto
      = "PremiumFeatureAnimatedProfilePhoto"
  shortShow PremiumFeatureForumTopicIcon
      = "PremiumFeatureForumTopicIcon"
  shortShow PremiumFeatureAppIcons
      = "PremiumFeatureAppIcons"
  shortShow PremiumFeatureRealTimeChatTranslation
      = "PremiumFeatureRealTimeChatTranslation"
  shortShow PremiumFeatureUpgradedStories
      = "PremiumFeatureUpgradedStories"
  shortShow PremiumFeatureChatBoost
      = "PremiumFeatureChatBoost"
  shortShow PremiumFeatureAccentColor
      = "PremiumFeatureAccentColor"
  shortShow PremiumFeatureBackgroundForBoth
      = "PremiumFeatureBackgroundForBoth"
  shortShow PremiumFeatureSavedMessagesTags
      = "PremiumFeatureSavedMessagesTags"
  shortShow PremiumFeatureMessagePrivacy
      = "PremiumFeatureMessagePrivacy"
  shortShow PremiumFeatureLastSeenTimes
      = "PremiumFeatureLastSeenTimes"
  shortShow PremiumFeatureBusiness
      = "PremiumFeatureBusiness"
  shortShow PremiumFeatureMessageEffects
      = "PremiumFeatureMessageEffects"
  shortShow PremiumFeatureChecklists
      = "PremiumFeatureChecklists"
  shortShow PremiumFeaturePaidMessages
      = "PremiumFeaturePaidMessages"
  shortShow PremiumFeatureProtectPrivateChatContent
      = "PremiumFeatureProtectPrivateChatContent"
  shortShow PremiumFeatureTextComposition
      = "PremiumFeatureTextComposition"
  shortShow PremiumFeatureRichMessages
      = "PremiumFeatureRichMessages"

instance AT.FromJSON PremiumFeature where
  parseJSON (AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "premiumFeatureIncreasedLimits"           -> pure PremiumFeatureIncreasedLimits
      "premiumFeatureIncreasedUploadFileSize"   -> pure PremiumFeatureIncreasedUploadFileSize
      "premiumFeatureImprovedDownloadSpeed"     -> pure PremiumFeatureImprovedDownloadSpeed
      "premiumFeatureVoiceRecognition"          -> pure PremiumFeatureVoiceRecognition
      "premiumFeatureDisabledAds"               -> pure PremiumFeatureDisabledAds
      "premiumFeatureUniqueReactions"           -> pure PremiumFeatureUniqueReactions
      "premiumFeatureUniqueStickers"            -> pure PremiumFeatureUniqueStickers
      "premiumFeatureCustomEmoji"               -> pure PremiumFeatureCustomEmoji
      "premiumFeatureAdvancedChatManagement"    -> pure PremiumFeatureAdvancedChatManagement
      "premiumFeatureProfileBadge"              -> pure PremiumFeatureProfileBadge
      "premiumFeatureEmojiStatus"               -> pure PremiumFeatureEmojiStatus
      "premiumFeatureAnimatedProfilePhoto"      -> pure PremiumFeatureAnimatedProfilePhoto
      "premiumFeatureForumTopicIcon"            -> pure PremiumFeatureForumTopicIcon
      "premiumFeatureAppIcons"                  -> pure PremiumFeatureAppIcons
      "premiumFeatureRealTimeChatTranslation"   -> pure PremiumFeatureRealTimeChatTranslation
      "premiumFeatureUpgradedStories"           -> pure PremiumFeatureUpgradedStories
      "premiumFeatureChatBoost"                 -> pure PremiumFeatureChatBoost
      "premiumFeatureAccentColor"               -> pure PremiumFeatureAccentColor
      "premiumFeatureBackgroundForBoth"         -> pure PremiumFeatureBackgroundForBoth
      "premiumFeatureSavedMessagesTags"         -> pure PremiumFeatureSavedMessagesTags
      "premiumFeatureMessagePrivacy"            -> pure PremiumFeatureMessagePrivacy
      "premiumFeatureLastSeenTimes"             -> pure PremiumFeatureLastSeenTimes
      "premiumFeatureBusiness"                  -> pure PremiumFeatureBusiness
      "premiumFeatureMessageEffects"            -> pure PremiumFeatureMessageEffects
      "premiumFeatureChecklists"                -> pure PremiumFeatureChecklists
      "premiumFeaturePaidMessages"              -> pure PremiumFeaturePaidMessages
      "premiumFeatureProtectPrivateChatContent" -> pure PremiumFeatureProtectPrivateChatContent
      "premiumFeatureTextComposition"           -> pure PremiumFeatureTextComposition
      "premiumFeatureRichMessages"              -> pure PremiumFeatureRichMessages
      _                                         -> mempty
    
  parseJSON _ = mempty

instance AT.ToJSON PremiumFeature where
  toJSON PremiumFeatureIncreasedLimits
      = A.object
        [ "@type" A..= AT.String "premiumFeatureIncreasedLimits"
        ]
  toJSON PremiumFeatureIncreasedUploadFileSize
      = A.object
        [ "@type" A..= AT.String "premiumFeatureIncreasedUploadFileSize"
        ]
  toJSON PremiumFeatureImprovedDownloadSpeed
      = A.object
        [ "@type" A..= AT.String "premiumFeatureImprovedDownloadSpeed"
        ]
  toJSON PremiumFeatureVoiceRecognition
      = A.object
        [ "@type" A..= AT.String "premiumFeatureVoiceRecognition"
        ]
  toJSON PremiumFeatureDisabledAds
      = A.object
        [ "@type" A..= AT.String "premiumFeatureDisabledAds"
        ]
  toJSON PremiumFeatureUniqueReactions
      = A.object
        [ "@type" A..= AT.String "premiumFeatureUniqueReactions"
        ]
  toJSON PremiumFeatureUniqueStickers
      = A.object
        [ "@type" A..= AT.String "premiumFeatureUniqueStickers"
        ]
  toJSON PremiumFeatureCustomEmoji
      = A.object
        [ "@type" A..= AT.String "premiumFeatureCustomEmoji"
        ]
  toJSON PremiumFeatureAdvancedChatManagement
      = A.object
        [ "@type" A..= AT.String "premiumFeatureAdvancedChatManagement"
        ]
  toJSON PremiumFeatureProfileBadge
      = A.object
        [ "@type" A..= AT.String "premiumFeatureProfileBadge"
        ]
  toJSON PremiumFeatureEmojiStatus
      = A.object
        [ "@type" A..= AT.String "premiumFeatureEmojiStatus"
        ]
  toJSON PremiumFeatureAnimatedProfilePhoto
      = A.object
        [ "@type" A..= AT.String "premiumFeatureAnimatedProfilePhoto"
        ]
  toJSON PremiumFeatureForumTopicIcon
      = A.object
        [ "@type" A..= AT.String "premiumFeatureForumTopicIcon"
        ]
  toJSON PremiumFeatureAppIcons
      = A.object
        [ "@type" A..= AT.String "premiumFeatureAppIcons"
        ]
  toJSON PremiumFeatureRealTimeChatTranslation
      = A.object
        [ "@type" A..= AT.String "premiumFeatureRealTimeChatTranslation"
        ]
  toJSON PremiumFeatureUpgradedStories
      = A.object
        [ "@type" A..= AT.String "premiumFeatureUpgradedStories"
        ]
  toJSON PremiumFeatureChatBoost
      = A.object
        [ "@type" A..= AT.String "premiumFeatureChatBoost"
        ]
  toJSON PremiumFeatureAccentColor
      = A.object
        [ "@type" A..= AT.String "premiumFeatureAccentColor"
        ]
  toJSON PremiumFeatureBackgroundForBoth
      = A.object
        [ "@type" A..= AT.String "premiumFeatureBackgroundForBoth"
        ]
  toJSON PremiumFeatureSavedMessagesTags
      = A.object
        [ "@type" A..= AT.String "premiumFeatureSavedMessagesTags"
        ]
  toJSON PremiumFeatureMessagePrivacy
      = A.object
        [ "@type" A..= AT.String "premiumFeatureMessagePrivacy"
        ]
  toJSON PremiumFeatureLastSeenTimes
      = A.object
        [ "@type" A..= AT.String "premiumFeatureLastSeenTimes"
        ]
  toJSON PremiumFeatureBusiness
      = A.object
        [ "@type" A..= AT.String "premiumFeatureBusiness"
        ]
  toJSON PremiumFeatureMessageEffects
      = A.object
        [ "@type" A..= AT.String "premiumFeatureMessageEffects"
        ]
  toJSON PremiumFeatureChecklists
      = A.object
        [ "@type" A..= AT.String "premiumFeatureChecklists"
        ]
  toJSON PremiumFeaturePaidMessages
      = A.object
        [ "@type" A..= AT.String "premiumFeaturePaidMessages"
        ]
  toJSON PremiumFeatureProtectPrivateChatContent
      = A.object
        [ "@type" A..= AT.String "premiumFeatureProtectPrivateChatContent"
        ]
  toJSON PremiumFeatureTextComposition
      = A.object
        [ "@type" A..= AT.String "premiumFeatureTextComposition"
        ]
  toJSON PremiumFeatureRichMessages
      = A.object
        [ "@type" A..= AT.String "premiumFeatureRichMessages"
        ]

