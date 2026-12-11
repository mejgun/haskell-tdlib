module TD.GeneralResult (GeneralResult(..)) where

import Control.Applicative (Alternative ((<|>)))
import Data.Aeson (FromJSON (parseJSON))
import qualified Data.Aeson.Types as T
import qualified TD.Lib.Internal as I
import qualified TD.Data.AccountTtl as AccountTtl
import qualified TD.Data.AddedProxies as AddedProxies
import qualified TD.Data.AddedProxy as AddedProxy
import qualified TD.Data.AddedReactions as AddedReactions
import qualified TD.Data.AnimatedEmoji as AnimatedEmoji
import qualified TD.Data.Animation as Animation
import qualified TD.Data.Animations as Animations
import qualified TD.Data.ArchiveChatListSettings as ArchiveChatListSettings
import qualified TD.Data.AttachmentMenuBot as AttachmentMenuBot
import qualified TD.Data.Audios as Audios
import qualified TD.Data.AuthenticationCodeInfo as AuthenticationCodeInfo
import qualified TD.Data.AuthorizationState as AuthorizationState
import qualified TD.Data.AutoDownloadSettingsPresets as AutoDownloadSettingsPresets
import qualified TD.Data.AutosaveSettings as AutosaveSettings
import qualified TD.Data.AvailableGifts as AvailableGifts
import qualified TD.Data.AvailableReactions as AvailableReactions
import qualified TD.Data.Background as Background
import qualified TD.Data.Backgrounds as Backgrounds
import qualified TD.Data.BankCardInfo as BankCardInfo
import qualified TD.Data.BasicGroup as BasicGroup
import qualified TD.Data.BasicGroupFullInfo as BasicGroupFullInfo
import qualified TD.Data.BotAccessSettings as BotAccessSettings
import qualified TD.Data.BotCommands as BotCommands
import qualified TD.Data.BotMediaPreview as BotMediaPreview
import qualified TD.Data.BotMediaPreviewInfo as BotMediaPreviewInfo
import qualified TD.Data.BotMediaPreviews as BotMediaPreviews
import qualified TD.Data.BotMenuButton as BotMenuButton
import qualified TD.Data.BusinessChatLink as BusinessChatLink
import qualified TD.Data.BusinessChatLinkInfo as BusinessChatLinkInfo
import qualified TD.Data.BusinessChatLinks as BusinessChatLinks
import qualified TD.Data.BusinessConnectedBotInfo as BusinessConnectedBotInfo
import qualified TD.Data.BusinessConnection as BusinessConnection
import qualified TD.Data.BusinessFeatures as BusinessFeatures
import qualified TD.Data.BusinessMessage as BusinessMessage
import qualified TD.Data.BusinessMessages as BusinessMessages
import qualified TD.Data.CallId as CallId
import qualified TD.Data.CallPacketRecoveryModel as CallPacketRecoveryModel
import qualified TD.Data.CallbackQueryAnswer as CallbackQueryAnswer
import qualified TD.Data.CanPostStoryResult as CanPostStoryResult
import qualified TD.Data.CanSendGiftResult as CanSendGiftResult
import qualified TD.Data.CanSendMessageToUserResult as CanSendMessageToUserResult
import qualified TD.Data.CanTransferOwnershipResult as CanTransferOwnershipResult
import qualified TD.Data.Chat as Chat
import qualified TD.Data.ChatActiveStories as ChatActiveStories
import qualified TD.Data.ChatAdministrators as ChatAdministrators
import qualified TD.Data.ChatBoostFeatures as ChatBoostFeatures
import qualified TD.Data.ChatBoostLevelFeatures as ChatBoostLevelFeatures
import qualified TD.Data.ChatBoostLink as ChatBoostLink
import qualified TD.Data.ChatBoostLinkInfo as ChatBoostLinkInfo
import qualified TD.Data.ChatBoostSlots as ChatBoostSlots
import qualified TD.Data.ChatBoostStatus as ChatBoostStatus
import qualified TD.Data.ChatEvents as ChatEvents
import qualified TD.Data.ChatFolder as ChatFolder
import qualified TD.Data.ChatFolderIcon as ChatFolderIcon
import qualified TD.Data.ChatFolderInfo as ChatFolderInfo
import qualified TD.Data.ChatFolderInviteLink as ChatFolderInviteLink
import qualified TD.Data.ChatFolderInviteLinkInfo as ChatFolderInviteLinkInfo
import qualified TD.Data.ChatFolderInviteLinks as ChatFolderInviteLinks
import qualified TD.Data.ChatInviteLink as ChatInviteLink
import qualified TD.Data.ChatInviteLinkCounts as ChatInviteLinkCounts
import qualified TD.Data.ChatInviteLinkInfo as ChatInviteLinkInfo
import qualified TD.Data.ChatInviteLinkMembers as ChatInviteLinkMembers
import qualified TD.Data.ChatInviteLinks as ChatInviteLinks
import qualified TD.Data.ChatJoinRequests as ChatJoinRequests
import qualified TD.Data.ChatJoinResult as ChatJoinResult
import qualified TD.Data.ChatLists as ChatLists
import qualified TD.Data.ChatMember as ChatMember
import qualified TD.Data.ChatMembers as ChatMembers
import qualified TD.Data.ChatMessageCounts as ChatMessageCounts
import qualified TD.Data.ChatMessageSenders as ChatMessageSenders
import qualified TD.Data.ChatPhotos as ChatPhotos
import qualified TD.Data.ChatRevenueStatistics as ChatRevenueStatistics
import qualified TD.Data.ChatRevenueTransactions as ChatRevenueTransactions
import qualified TD.Data.ChatStatistics as ChatStatistics
import qualified TD.Data.Chats as Chats
import qualified TD.Data.CheckChatUsernameResult as CheckChatUsernameResult
import qualified TD.Data.CheckStickerSetNameResult as CheckStickerSetNameResult
import qualified TD.Data.CollectibleItemInfo as CollectibleItemInfo
import qualified TD.Data.Communities as Communities
import qualified TD.Data.CommunityAddChatRequests as CommunityAddChatRequests
import qualified TD.Data.CommunityAdministrators as CommunityAdministrators
import qualified TD.Data.CommunityBannedMembers as CommunityBannedMembers
import qualified TD.Data.CommunityFullInfo as CommunityFullInfo
import qualified TD.Data.CommunityId as CommunityId
import qualified TD.Data.CommunityMemberChats as CommunityMemberChats
import qualified TD.Data.ConnectedAffiliateProgram as ConnectedAffiliateProgram
import qualified TD.Data.ConnectedAffiliatePrograms as ConnectedAffiliatePrograms
import qualified TD.Data.ConnectedWebsites as ConnectedWebsites
import qualified TD.Data.Count as Count
import qualified TD.Data.Countries as Countries
import qualified TD.Data.CountryInfo as CountryInfo
import qualified TD.Data.CraftGiftResult as CraftGiftResult
import qualified TD.Data.CreatedBasicGroupChat as CreatedBasicGroupChat
import qualified TD.Data.Currencies as Currencies
import qualified TD.Data.CurrencyExchangeRates as CurrencyExchangeRates
import qualified TD.Data.CurrentWeather as CurrentWeather
import qualified TD.Data.CustomRequestResult as CustomRequestResult
import qualified TD.Data.Data as Data
import qualified TD.Data.DatabaseStatistics as DatabaseStatistics
import qualified TD.Data.DeepLinkInfo as DeepLinkInfo
import qualified TD.Data.DirectMessagesChatTopic as DirectMessagesChatTopic
import qualified TD.Data.EmailAddressAuthenticationCodeInfo as EmailAddressAuthenticationCodeInfo
import qualified TD.Data.EmojiCategories as EmojiCategories
import qualified TD.Data.EmojiKeywords as EmojiKeywords
import qualified TD.Data.EmojiReaction as EmojiReaction
import qualified TD.Data.EmojiStatusCustomEmojis as EmojiStatusCustomEmojis
import qualified TD.Data.EmojiStatuses as EmojiStatuses
import qualified TD.Data.Emojis as Emojis
import qualified TD.Data.Error as Error
import qualified TD.Data.FailedToAddMembers as FailedToAddMembers
import qualified TD.Data.File as File
import qualified TD.Data.FileDownloadedPrefixSize as FileDownloadedPrefixSize
import qualified TD.Data.FixedText as FixedText
import qualified TD.Data.FormattedText as FormattedText
import qualified TD.Data.ForumTopic as ForumTopic
import qualified TD.Data.ForumTopicInfo as ForumTopicInfo
import qualified TD.Data.ForumTopics as ForumTopics
import qualified TD.Data.FoundAffiliatePrograms as FoundAffiliatePrograms
import qualified TD.Data.FoundChatBoosts as FoundChatBoosts
import qualified TD.Data.FoundChatMessages as FoundChatMessages
import qualified TD.Data.FoundFileDownloads as FoundFileDownloads
import qualified TD.Data.FoundMessages as FoundMessages
import qualified TD.Data.FoundPosition as FoundPosition
import qualified TD.Data.FoundPositions as FoundPositions
import qualified TD.Data.FoundPublicPosts as FoundPublicPosts
import qualified TD.Data.FoundStories as FoundStories
import qualified TD.Data.FoundUsers as FoundUsers
import qualified TD.Data.FoundWebApp as FoundWebApp
import qualified TD.Data.GameHighScores as GameHighScores
import qualified TD.Data.GiftAuctionAcquiredGifts as GiftAuctionAcquiredGifts
import qualified TD.Data.GiftAuctionState as GiftAuctionState
import qualified TD.Data.GiftChatThemes as GiftChatThemes
import qualified TD.Data.GiftCollection as GiftCollection
import qualified TD.Data.GiftCollections as GiftCollections
import qualified TD.Data.GiftOnChainPurchaseOfferTransaction as GiftOnChainPurchaseOfferTransaction
import qualified TD.Data.GiftOnChainSaleTransaction as GiftOnChainSaleTransaction
import qualified TD.Data.GiftResaleResult as GiftResaleResult
import qualified TD.Data.GiftUpgradePreview as GiftUpgradePreview
import qualified TD.Data.GiftUpgradeVariants as GiftUpgradeVariants
import qualified TD.Data.GiftsForCrafting as GiftsForCrafting
import qualified TD.Data.GiftsForResale as GiftsForResale
import qualified TD.Data.GiveawayInfo as GiveawayInfo
import qualified TD.Data.GramRevenueStatistics as GramRevenueStatistics
import qualified TD.Data.GroupCall as GroupCall
import qualified TD.Data.GroupCallId as GroupCallId
import qualified TD.Data.GroupCallInfo as GroupCallInfo
import qualified TD.Data.GroupCallParticipant as GroupCallParticipant
import qualified TD.Data.GroupCallParticipants as GroupCallParticipants
import qualified TD.Data.GroupCallStreams as GroupCallStreams
import qualified TD.Data.Hashtags as Hashtags
import qualified TD.Data.HttpUrl as HttpUrl
import qualified TD.Data.ImportedContacts as ImportedContacts
import qualified TD.Data.InlineMessageId as InlineMessageId
import qualified TD.Data.InlineQueryResults as InlineQueryResults
import qualified TD.Data.InternalLinkType as InternalLinkType
import qualified TD.Data.InviteGroupCallParticipantResult as InviteGroupCallParticipantResult
import qualified TD.Data.JsonValue as JsonValue
import qualified TD.Data.KeyboardButton as KeyboardButton
import qualified TD.Data.LanguagePackInfo as LanguagePackInfo
import qualified TD.Data.LanguagePackStringValue as LanguagePackStringValue
import qualified TD.Data.LanguagePackStrings as LanguagePackStrings
import qualified TD.Data.LinkPreview as LinkPreview
import qualified TD.Data.LiveStoryDonors as LiveStoryDonors
import qualified TD.Data.LocalizationTargetInfo as LocalizationTargetInfo
import qualified TD.Data.LogStream as LogStream
import qualified TD.Data.LogTags as LogTags
import qualified TD.Data.LogVerbosityLevel as LogVerbosityLevel
import qualified TD.Data.LoginUrlInfo as LoginUrlInfo
import qualified TD.Data.MainWebApp as MainWebApp
import qualified TD.Data.Message as Message
import qualified TD.Data.MessageAutoDeleteTime as MessageAutoDeleteTime
import qualified TD.Data.MessageCalendar as MessageCalendar
import qualified TD.Data.MessageEffect as MessageEffect
import qualified TD.Data.MessageFileType as MessageFileType
import qualified TD.Data.MessageLink as MessageLink
import qualified TD.Data.MessageLinkInfo as MessageLinkInfo
import qualified TD.Data.MessagePositions as MessagePositions
import qualified TD.Data.MessageProperties as MessageProperties
import qualified TD.Data.MessageReadDate as MessageReadDate
import qualified TD.Data.MessageSender as MessageSender
import qualified TD.Data.MessageSenders as MessageSenders
import qualified TD.Data.MessageStatistics as MessageStatistics
import qualified TD.Data.MessageThreadInfo as MessageThreadInfo
import qualified TD.Data.MessageViewers as MessageViewers
import qualified TD.Data.Messages as Messages
import qualified TD.Data.NetworkStatistics as NetworkStatistics
import qualified TD.Data.NewChatPrivacySettings as NewChatPrivacySettings
import qualified TD.Data.NewsfeedInterestCategories as NewsfeedInterestCategories
import qualified TD.Data.NewsfeedRecommendations as NewsfeedRecommendations
import qualified TD.Data.NewsfeedSponsoredMessages as NewsfeedSponsoredMessages
import qualified TD.Data.NotificationSound as NotificationSound
import qualified TD.Data.NotificationSounds as NotificationSounds
import qualified TD.Data.OauthLinkInfo as OauthLinkInfo
import qualified TD.Data.Ok as Ok
import qualified TD.Data.OnRampPaymentAvailability as OnRampPaymentAvailability
import qualified TD.Data.OnRampPaymentLimits as OnRampPaymentLimits
import qualified TD.Data.OnRampPaymentQuote as OnRampPaymentQuote
import qualified TD.Data.OnRampPaymentSession as OnRampPaymentSession
import qualified TD.Data.OnRampProviders as OnRampProviders
import qualified TD.Data.OptionValue as OptionValue
import qualified TD.Data.OrderInfo as OrderInfo
import qualified TD.Data.Outline as Outline
import qualified TD.Data.Passkey as Passkey
import qualified TD.Data.Passkeys as Passkeys
import qualified TD.Data.PassportAuthorizationForm as PassportAuthorizationForm
import qualified TD.Data.PassportElement as PassportElement
import qualified TD.Data.PassportElements as PassportElements
import qualified TD.Data.PassportElementsWithErrors as PassportElementsWithErrors
import qualified TD.Data.PasswordState as PasswordState
import qualified TD.Data.PaymentForm as PaymentForm
import qualified TD.Data.PaymentReceipt as PaymentReceipt
import qualified TD.Data.PaymentResult as PaymentResult
import qualified TD.Data.PhoneNumberInfo as PhoneNumberInfo
import qualified TD.Data.PollOptionProperties as PollOptionProperties
import qualified TD.Data.PollVoteStatistics as PollVoteStatistics
import qualified TD.Data.PollVoters as PollVoters
import qualified TD.Data.PremiumFeatures as PremiumFeatures
import qualified TD.Data.PremiumGiftCodeInfo as PremiumGiftCodeInfo
import qualified TD.Data.PremiumGiftPaymentOptions as PremiumGiftPaymentOptions
import qualified TD.Data.PremiumGiveawayPaymentOptions as PremiumGiveawayPaymentOptions
import qualified TD.Data.PremiumLimit as PremiumLimit
import qualified TD.Data.PremiumState as PremiumState
import qualified TD.Data.PreparedInlineMessage as PreparedInlineMessage
import qualified TD.Data.PreparedInlineMessageId as PreparedInlineMessageId
import qualified TD.Data.ProfileShareThemeBackdrops as ProfileShareThemeBackdrops
import qualified TD.Data.PublicForwards as PublicForwards
import qualified TD.Data.PublicPostSearchLimits as PublicPostSearchLimits
import qualified TD.Data.PushReceiverId as PushReceiverId
import qualified TD.Data.QuickReplyMessage as QuickReplyMessage
import qualified TD.Data.QuickReplyMessages as QuickReplyMessages
import qualified TD.Data.ReadDatePrivacySettings as ReadDatePrivacySettings
import qualified TD.Data.ReceivedGift as ReceivedGift
import qualified TD.Data.ReceivedGifts as ReceivedGifts
import qualified TD.Data.RecommendedChatFolders as RecommendedChatFolders
import qualified TD.Data.RecoveryEmailAddress as RecoveryEmailAddress
import qualified TD.Data.ReportChatResult as ReportChatResult
import qualified TD.Data.ReportSponsoredResult as ReportSponsoredResult
import qualified TD.Data.ReportStoryResult as ReportStoryResult
import qualified TD.Data.ResetPasswordResult as ResetPasswordResult
import qualified TD.Data.RichMessage as RichMessage
import qualified TD.Data.RtmpUrl as RtmpUrl
import qualified TD.Data.SavedMessagesTags as SavedMessagesTags
import qualified TD.Data.ScopeNotificationSettings as ScopeNotificationSettings
import qualified TD.Data.Seconds as Seconds
import qualified TD.Data.SecretChat as SecretChat
import qualified TD.Data.Session as Session
import qualified TD.Data.Sessions as Sessions
import qualified TD.Data.SpeechRecognitionLanguages as SpeechRecognitionLanguages
import qualified TD.Data.SpeechRecognitionModels as SpeechRecognitionModels
import qualified TD.Data.SponsoredChats as SponsoredChats
import qualified TD.Data.SponsoredMessages as SponsoredMessages
import qualified TD.Data.StakeDiceState as StakeDiceState
import qualified TD.Data.StarAmount as StarAmount
import qualified TD.Data.StarCount as StarCount
import qualified TD.Data.StarGiveawayPaymentOptions as StarGiveawayPaymentOptions
import qualified TD.Data.StarPaymentOptions as StarPaymentOptions
import qualified TD.Data.StarRevenueStatistics as StarRevenueStatistics
import qualified TD.Data.StarSubscriptions as StarSubscriptions
import qualified TD.Data.StarTransactions as StarTransactions
import qualified TD.Data.StartLiveStoryResult as StartLiveStoryResult
import qualified TD.Data.StatisticalGraph as StatisticalGraph
import qualified TD.Data.Sticker as Sticker
import qualified TD.Data.StickerSet as StickerSet
import qualified TD.Data.StickerSets as StickerSets
import qualified TD.Data.Stickers as Stickers
import qualified TD.Data.StorageStatistics as StorageStatistics
import qualified TD.Data.StorageStatisticsFast as StorageStatisticsFast
import qualified TD.Data.Stories as Stories
import qualified TD.Data.Story as Story
import qualified TD.Data.StoryAlbum as StoryAlbum
import qualified TD.Data.StoryAlbums as StoryAlbums
import qualified TD.Data.StoryInteractions as StoryInteractions
import qualified TD.Data.StoryStatistics as StoryStatistics
import qualified TD.Data.Supergroup as Supergroup
import qualified TD.Data.SupergroupFullInfo as SupergroupFullInfo
import qualified TD.Data.TMeUrls as TMeUrls
import qualified TD.Data.TemporaryPasswordState as TemporaryPasswordState
import qualified TD.Data.TestBytes as TestBytes
import qualified TD.Data.TestInt as TestInt
import qualified TD.Data.TestString as TestString
import qualified TD.Data.TestVectorInt as TestVectorInt
import qualified TD.Data.TestVectorIntObject as TestVectorIntObject
import qualified TD.Data.TestVectorString as TestVectorString
import qualified TD.Data.TestVectorStringObject as TestVectorStringObject
import qualified TD.Data.Text as Text
import qualified TD.Data.TextCompositionStyle as TextCompositionStyle
import qualified TD.Data.TextCompositionStyleExample as TextCompositionStyleExample
import qualified TD.Data.TextEntities as TextEntities
import qualified TD.Data.TextRanges as TextRanges
import qualified TD.Data.TimeZones as TimeZones
import qualified TD.Data.TonCenterStreamingApiUrl as TonCenterStreamingApiUrl
import qualified TD.Data.TonConnectChallenge as TonConnectChallenge
import qualified TD.Data.TonConnectRequests as TonConnectRequests
import qualified TD.Data.TonConnectSession as TonConnectSession
import qualified TD.Data.TonConnectSessionEventId as TonConnectSessionEventId
import qualified TD.Data.TonConnectSessions as TonConnectSessions
import qualified TD.Data.TonNfts as TonNfts
import qualified TD.Data.TonTransactions as TonTransactions
import qualified TD.Data.TonWalletCard as TonWalletCard
import qualified TD.Data.TonWalletOwnershipProofChallenge as TonWalletOwnershipProofChallenge
import qualified TD.Data.TonWalletSecretPhrase as TonWalletSecretPhrase
import qualified TD.Data.TonWalletStakingInfo as TonWalletStakingInfo
import qualified TD.Data.TonWalletStakingTransaction as TonWalletStakingTransaction
import qualified TD.Data.TonWalletTransaction as TonWalletTransaction
import qualified TD.Data.TonWalletTransactions as TonWalletTransactions
import qualified TD.Data.TonWalletTransferResult as TonWalletTransferResult
import qualified TD.Data.TrendingStickerSets as TrendingStickerSets
import qualified TD.Data.Update as Update
import qualified TD.Data.Updates as Updates
import qualified TD.Data.UpgradeGiftResult as UpgradeGiftResult
import qualified TD.Data.UpgradedGift as UpgradedGift
import qualified TD.Data.UpgradedGiftCollectionNames as UpgradedGiftCollectionNames
import qualified TD.Data.UpgradedGiftDepositInfo as UpgradedGiftDepositInfo
import qualified TD.Data.UpgradedGiftValueInfo as UpgradedGiftValueInfo
import qualified TD.Data.User as User
import qualified TD.Data.UserFullInfo as UserFullInfo
import qualified TD.Data.UserLink as UserLink
import qualified TD.Data.UserPrivacySettingRules as UserPrivacySettingRules
import qualified TD.Data.UserSupportInfo as UserSupportInfo
import qualified TD.Data.UserTonWalletAddress as UserTonWalletAddress
import qualified TD.Data.UserTonWalletAddresses as UserTonWalletAddresses
import qualified TD.Data.Users as Users
import qualified TD.Data.ValidatedOrderInfo as ValidatedOrderInfo
import qualified TD.Data.VideoMessageAdvertisements as VideoMessageAdvertisements
import qualified TD.Data.WalletBotBalance as WalletBotBalance
import qualified TD.Data.WebAppInfo as WebAppInfo
import qualified TD.Data.WebAppUrl as WebAppUrl
import qualified TD.Data.WebBrowserType as WebBrowserType
import qualified TD.Data.WebPageInstantView as WebPageInstantView
import qualified TD.Data.WidgetPublicData as WidgetPublicData
import qualified TD.Data.WidgetQueryAnswer as WidgetQueryAnswer

data GeneralResult
    = AccountTtl                          AccountTtl.AccountTtl
    | AddedProxies                        AddedProxies.AddedProxies
    | AddedProxy                          AddedProxy.AddedProxy
    | AddedReactions                      AddedReactions.AddedReactions
    | AnimatedEmoji                       AnimatedEmoji.AnimatedEmoji
    | Animation                           Animation.Animation
    | Animations                          Animations.Animations
    | ArchiveChatListSettings             ArchiveChatListSettings.ArchiveChatListSettings
    | AttachmentMenuBot                   AttachmentMenuBot.AttachmentMenuBot
    | Audios                              Audios.Audios
    | AuthenticationCodeInfo              AuthenticationCodeInfo.AuthenticationCodeInfo
    | AuthorizationState                  AuthorizationState.AuthorizationState
    | AutoDownloadSettingsPresets         AutoDownloadSettingsPresets.AutoDownloadSettingsPresets
    | AutosaveSettings                    AutosaveSettings.AutosaveSettings
    | AvailableGifts                      AvailableGifts.AvailableGifts
    | AvailableReactions                  AvailableReactions.AvailableReactions
    | Background                          Background.Background
    | Backgrounds                         Backgrounds.Backgrounds
    | BankCardInfo                        BankCardInfo.BankCardInfo
    | BasicGroup                          BasicGroup.BasicGroup
    | BasicGroupFullInfo                  BasicGroupFullInfo.BasicGroupFullInfo
    | BotAccessSettings                   BotAccessSettings.BotAccessSettings
    | BotCommands                         BotCommands.BotCommands
    | BotMediaPreview                     BotMediaPreview.BotMediaPreview
    | BotMediaPreviewInfo                 BotMediaPreviewInfo.BotMediaPreviewInfo
    | BotMediaPreviews                    BotMediaPreviews.BotMediaPreviews
    | BotMenuButton                       BotMenuButton.BotMenuButton
    | BusinessChatLink                    BusinessChatLink.BusinessChatLink
    | BusinessChatLinkInfo                BusinessChatLinkInfo.BusinessChatLinkInfo
    | BusinessChatLinks                   BusinessChatLinks.BusinessChatLinks
    | BusinessConnectedBotInfo            BusinessConnectedBotInfo.BusinessConnectedBotInfo
    | BusinessConnection                  BusinessConnection.BusinessConnection
    | BusinessFeatures                    BusinessFeatures.BusinessFeatures
    | BusinessMessage                     BusinessMessage.BusinessMessage
    | BusinessMessages                    BusinessMessages.BusinessMessages
    | CallId                              CallId.CallId
    | CallPacketRecoveryModel             CallPacketRecoveryModel.CallPacketRecoveryModel
    | CallbackQueryAnswer                 CallbackQueryAnswer.CallbackQueryAnswer
    | CanPostStoryResult                  CanPostStoryResult.CanPostStoryResult
    | CanSendGiftResult                   CanSendGiftResult.CanSendGiftResult
    | CanSendMessageToUserResult          CanSendMessageToUserResult.CanSendMessageToUserResult
    | CanTransferOwnershipResult          CanTransferOwnershipResult.CanTransferOwnershipResult
    | Chat                                Chat.Chat
    | ChatActiveStories                   ChatActiveStories.ChatActiveStories
    | ChatAdministrators                  ChatAdministrators.ChatAdministrators
    | ChatBoostFeatures                   ChatBoostFeatures.ChatBoostFeatures
    | ChatBoostLevelFeatures              ChatBoostLevelFeatures.ChatBoostLevelFeatures
    | ChatBoostLink                       ChatBoostLink.ChatBoostLink
    | ChatBoostLinkInfo                   ChatBoostLinkInfo.ChatBoostLinkInfo
    | ChatBoostSlots                      ChatBoostSlots.ChatBoostSlots
    | ChatBoostStatus                     ChatBoostStatus.ChatBoostStatus
    | ChatEvents                          ChatEvents.ChatEvents
    | ChatFolder                          ChatFolder.ChatFolder
    | ChatFolderIcon                      ChatFolderIcon.ChatFolderIcon
    | ChatFolderInfo                      ChatFolderInfo.ChatFolderInfo
    | ChatFolderInviteLink                ChatFolderInviteLink.ChatFolderInviteLink
    | ChatFolderInviteLinkInfo            ChatFolderInviteLinkInfo.ChatFolderInviteLinkInfo
    | ChatFolderInviteLinks               ChatFolderInviteLinks.ChatFolderInviteLinks
    | ChatInviteLink                      ChatInviteLink.ChatInviteLink
    | ChatInviteLinkCounts                ChatInviteLinkCounts.ChatInviteLinkCounts
    | ChatInviteLinkInfo                  ChatInviteLinkInfo.ChatInviteLinkInfo
    | ChatInviteLinkMembers               ChatInviteLinkMembers.ChatInviteLinkMembers
    | ChatInviteLinks                     ChatInviteLinks.ChatInviteLinks
    | ChatJoinRequests                    ChatJoinRequests.ChatJoinRequests
    | ChatJoinResult                      ChatJoinResult.ChatJoinResult
    | ChatLists                           ChatLists.ChatLists
    | ChatMember                          ChatMember.ChatMember
    | ChatMembers                         ChatMembers.ChatMembers
    | ChatMessageCounts                   ChatMessageCounts.ChatMessageCounts
    | ChatMessageSenders                  ChatMessageSenders.ChatMessageSenders
    | ChatPhotos                          ChatPhotos.ChatPhotos
    | ChatRevenueStatistics               ChatRevenueStatistics.ChatRevenueStatistics
    | ChatRevenueTransactions             ChatRevenueTransactions.ChatRevenueTransactions
    | ChatStatistics                      ChatStatistics.ChatStatistics
    | Chats                               Chats.Chats
    | CheckChatUsernameResult             CheckChatUsernameResult.CheckChatUsernameResult
    | CheckStickerSetNameResult           CheckStickerSetNameResult.CheckStickerSetNameResult
    | CollectibleItemInfo                 CollectibleItemInfo.CollectibleItemInfo
    | Communities                         Communities.Communities
    | CommunityAddChatRequests            CommunityAddChatRequests.CommunityAddChatRequests
    | CommunityAdministrators             CommunityAdministrators.CommunityAdministrators
    | CommunityBannedMembers              CommunityBannedMembers.CommunityBannedMembers
    | CommunityFullInfo                   CommunityFullInfo.CommunityFullInfo
    | CommunityId                         CommunityId.CommunityId
    | CommunityMemberChats                CommunityMemberChats.CommunityMemberChats
    | ConnectedAffiliateProgram           ConnectedAffiliateProgram.ConnectedAffiliateProgram
    | ConnectedAffiliatePrograms          ConnectedAffiliatePrograms.ConnectedAffiliatePrograms
    | ConnectedWebsites                   ConnectedWebsites.ConnectedWebsites
    | Count                               Count.Count
    | Countries                           Countries.Countries
    | CountryInfo                         CountryInfo.CountryInfo
    | CraftGiftResult                     CraftGiftResult.CraftGiftResult
    | CreatedBasicGroupChat               CreatedBasicGroupChat.CreatedBasicGroupChat
    | Currencies                          Currencies.Currencies
    | CurrencyExchangeRates               CurrencyExchangeRates.CurrencyExchangeRates
    | CurrentWeather                      CurrentWeather.CurrentWeather
    | CustomRequestResult                 CustomRequestResult.CustomRequestResult
    | Data                                Data.Data
    | DatabaseStatistics                  DatabaseStatistics.DatabaseStatistics
    | DeepLinkInfo                        DeepLinkInfo.DeepLinkInfo
    | DirectMessagesChatTopic             DirectMessagesChatTopic.DirectMessagesChatTopic
    | EmailAddressAuthenticationCodeInfo  EmailAddressAuthenticationCodeInfo.EmailAddressAuthenticationCodeInfo
    | EmojiCategories                     EmojiCategories.EmojiCategories
    | EmojiKeywords                       EmojiKeywords.EmojiKeywords
    | EmojiReaction                       EmojiReaction.EmojiReaction
    | EmojiStatusCustomEmojis             EmojiStatusCustomEmojis.EmojiStatusCustomEmojis
    | EmojiStatuses                       EmojiStatuses.EmojiStatuses
    | Emojis                              Emojis.Emojis
    | Error                               Error.Error
    | FailedToAddMembers                  FailedToAddMembers.FailedToAddMembers
    | File                                File.File
    | FileDownloadedPrefixSize            FileDownloadedPrefixSize.FileDownloadedPrefixSize
    | FixedText                           FixedText.FixedText
    | FormattedText                       FormattedText.FormattedText
    | ForumTopic                          ForumTopic.ForumTopic
    | ForumTopicInfo                      ForumTopicInfo.ForumTopicInfo
    | ForumTopics                         ForumTopics.ForumTopics
    | FoundAffiliatePrograms              FoundAffiliatePrograms.FoundAffiliatePrograms
    | FoundChatBoosts                     FoundChatBoosts.FoundChatBoosts
    | FoundChatMessages                   FoundChatMessages.FoundChatMessages
    | FoundFileDownloads                  FoundFileDownloads.FoundFileDownloads
    | FoundMessages                       FoundMessages.FoundMessages
    | FoundPosition                       FoundPosition.FoundPosition
    | FoundPositions                      FoundPositions.FoundPositions
    | FoundPublicPosts                    FoundPublicPosts.FoundPublicPosts
    | FoundStories                        FoundStories.FoundStories
    | FoundUsers                          FoundUsers.FoundUsers
    | FoundWebApp                         FoundWebApp.FoundWebApp
    | GameHighScores                      GameHighScores.GameHighScores
    | GiftAuctionAcquiredGifts            GiftAuctionAcquiredGifts.GiftAuctionAcquiredGifts
    | GiftAuctionState                    GiftAuctionState.GiftAuctionState
    | GiftChatThemes                      GiftChatThemes.GiftChatThemes
    | GiftCollection                      GiftCollection.GiftCollection
    | GiftCollections                     GiftCollections.GiftCollections
    | GiftOnChainPurchaseOfferTransaction GiftOnChainPurchaseOfferTransaction.GiftOnChainPurchaseOfferTransaction
    | GiftOnChainSaleTransaction          GiftOnChainSaleTransaction.GiftOnChainSaleTransaction
    | GiftResaleResult                    GiftResaleResult.GiftResaleResult
    | GiftUpgradePreview                  GiftUpgradePreview.GiftUpgradePreview
    | GiftUpgradeVariants                 GiftUpgradeVariants.GiftUpgradeVariants
    | GiftsForCrafting                    GiftsForCrafting.GiftsForCrafting
    | GiftsForResale                      GiftsForResale.GiftsForResale
    | GiveawayInfo                        GiveawayInfo.GiveawayInfo
    | GramRevenueStatistics               GramRevenueStatistics.GramRevenueStatistics
    | GroupCall                           GroupCall.GroupCall
    | GroupCallId                         GroupCallId.GroupCallId
    | GroupCallInfo                       GroupCallInfo.GroupCallInfo
    | GroupCallParticipant                GroupCallParticipant.GroupCallParticipant
    | GroupCallParticipants               GroupCallParticipants.GroupCallParticipants
    | GroupCallStreams                    GroupCallStreams.GroupCallStreams
    | Hashtags                            Hashtags.Hashtags
    | HttpUrl                             HttpUrl.HttpUrl
    | ImportedContacts                    ImportedContacts.ImportedContacts
    | InlineMessageId                     InlineMessageId.InlineMessageId
    | InlineQueryResults                  InlineQueryResults.InlineQueryResults
    | InternalLinkType                    InternalLinkType.InternalLinkType
    | InviteGroupCallParticipantResult    InviteGroupCallParticipantResult.InviteGroupCallParticipantResult
    | JsonValue                           JsonValue.JsonValue
    | KeyboardButton                      KeyboardButton.KeyboardButton
    | LanguagePackInfo                    LanguagePackInfo.LanguagePackInfo
    | LanguagePackStringValue             LanguagePackStringValue.LanguagePackStringValue
    | LanguagePackStrings                 LanguagePackStrings.LanguagePackStrings
    | LinkPreview                         LinkPreview.LinkPreview
    | LiveStoryDonors                     LiveStoryDonors.LiveStoryDonors
    | LocalizationTargetInfo              LocalizationTargetInfo.LocalizationTargetInfo
    | LogStream                           LogStream.LogStream
    | LogTags                             LogTags.LogTags
    | LogVerbosityLevel                   LogVerbosityLevel.LogVerbosityLevel
    | LoginUrlInfo                        LoginUrlInfo.LoginUrlInfo
    | MainWebApp                          MainWebApp.MainWebApp
    | Message                             Message.Message
    | MessageAutoDeleteTime               MessageAutoDeleteTime.MessageAutoDeleteTime
    | MessageCalendar                     MessageCalendar.MessageCalendar
    | MessageEffect                       MessageEffect.MessageEffect
    | MessageFileType                     MessageFileType.MessageFileType
    | MessageLink                         MessageLink.MessageLink
    | MessageLinkInfo                     MessageLinkInfo.MessageLinkInfo
    | MessagePositions                    MessagePositions.MessagePositions
    | MessageProperties                   MessageProperties.MessageProperties
    | MessageReadDate                     MessageReadDate.MessageReadDate
    | MessageSender                       MessageSender.MessageSender
    | MessageSenders                      MessageSenders.MessageSenders
    | MessageStatistics                   MessageStatistics.MessageStatistics
    | MessageThreadInfo                   MessageThreadInfo.MessageThreadInfo
    | MessageViewers                      MessageViewers.MessageViewers
    | Messages                            Messages.Messages
    | NetworkStatistics                   NetworkStatistics.NetworkStatistics
    | NewChatPrivacySettings              NewChatPrivacySettings.NewChatPrivacySettings
    | NewsfeedInterestCategories          NewsfeedInterestCategories.NewsfeedInterestCategories
    | NewsfeedRecommendations             NewsfeedRecommendations.NewsfeedRecommendations
    | NewsfeedSponsoredMessages           NewsfeedSponsoredMessages.NewsfeedSponsoredMessages
    | NotificationSound                   NotificationSound.NotificationSound
    | NotificationSounds                  NotificationSounds.NotificationSounds
    | OauthLinkInfo                       OauthLinkInfo.OauthLinkInfo
    | Ok                                  Ok.Ok
    | OnRampPaymentAvailability           OnRampPaymentAvailability.OnRampPaymentAvailability
    | OnRampPaymentLimits                 OnRampPaymentLimits.OnRampPaymentLimits
    | OnRampPaymentQuote                  OnRampPaymentQuote.OnRampPaymentQuote
    | OnRampPaymentSession                OnRampPaymentSession.OnRampPaymentSession
    | OnRampProviders                     OnRampProviders.OnRampProviders
    | OptionValue                         OptionValue.OptionValue
    | OrderInfo                           OrderInfo.OrderInfo
    | Outline                             Outline.Outline
    | Passkey                             Passkey.Passkey
    | Passkeys                            Passkeys.Passkeys
    | PassportAuthorizationForm           PassportAuthorizationForm.PassportAuthorizationForm
    | PassportElement                     PassportElement.PassportElement
    | PassportElements                    PassportElements.PassportElements
    | PassportElementsWithErrors          PassportElementsWithErrors.PassportElementsWithErrors
    | PasswordState                       PasswordState.PasswordState
    | PaymentForm                         PaymentForm.PaymentForm
    | PaymentReceipt                      PaymentReceipt.PaymentReceipt
    | PaymentResult                       PaymentResult.PaymentResult
    | PhoneNumberInfo                     PhoneNumberInfo.PhoneNumberInfo
    | PollOptionProperties                PollOptionProperties.PollOptionProperties
    | PollVoteStatistics                  PollVoteStatistics.PollVoteStatistics
    | PollVoters                          PollVoters.PollVoters
    | PremiumFeatures                     PremiumFeatures.PremiumFeatures
    | PremiumGiftCodeInfo                 PremiumGiftCodeInfo.PremiumGiftCodeInfo
    | PremiumGiftPaymentOptions           PremiumGiftPaymentOptions.PremiumGiftPaymentOptions
    | PremiumGiveawayPaymentOptions       PremiumGiveawayPaymentOptions.PremiumGiveawayPaymentOptions
    | PremiumLimit                        PremiumLimit.PremiumLimit
    | PremiumState                        PremiumState.PremiumState
    | PreparedInlineMessage               PreparedInlineMessage.PreparedInlineMessage
    | PreparedInlineMessageId             PreparedInlineMessageId.PreparedInlineMessageId
    | ProfileShareThemeBackdrops          ProfileShareThemeBackdrops.ProfileShareThemeBackdrops
    | PublicForwards                      PublicForwards.PublicForwards
    | PublicPostSearchLimits              PublicPostSearchLimits.PublicPostSearchLimits
    | PushReceiverId                      PushReceiverId.PushReceiverId
    | QuickReplyMessage                   QuickReplyMessage.QuickReplyMessage
    | QuickReplyMessages                  QuickReplyMessages.QuickReplyMessages
    | ReadDatePrivacySettings             ReadDatePrivacySettings.ReadDatePrivacySettings
    | ReceivedGift                        ReceivedGift.ReceivedGift
    | ReceivedGifts                       ReceivedGifts.ReceivedGifts
    | RecommendedChatFolders              RecommendedChatFolders.RecommendedChatFolders
    | RecoveryEmailAddress                RecoveryEmailAddress.RecoveryEmailAddress
    | ReportChatResult                    ReportChatResult.ReportChatResult
    | ReportSponsoredResult               ReportSponsoredResult.ReportSponsoredResult
    | ReportStoryResult                   ReportStoryResult.ReportStoryResult
    | ResetPasswordResult                 ResetPasswordResult.ResetPasswordResult
    | RichMessage                         RichMessage.RichMessage
    | RtmpUrl                             RtmpUrl.RtmpUrl
    | SavedMessagesTags                   SavedMessagesTags.SavedMessagesTags
    | ScopeNotificationSettings           ScopeNotificationSettings.ScopeNotificationSettings
    | Seconds                             Seconds.Seconds
    | SecretChat                          SecretChat.SecretChat
    | Session                             Session.Session
    | Sessions                            Sessions.Sessions
    | SpeechRecognitionLanguages          SpeechRecognitionLanguages.SpeechRecognitionLanguages
    | SpeechRecognitionModels             SpeechRecognitionModels.SpeechRecognitionModels
    | SponsoredChats                      SponsoredChats.SponsoredChats
    | SponsoredMessages                   SponsoredMessages.SponsoredMessages
    | StakeDiceState                      StakeDiceState.StakeDiceState
    | StarAmount                          StarAmount.StarAmount
    | StarCount                           StarCount.StarCount
    | StarGiveawayPaymentOptions          StarGiveawayPaymentOptions.StarGiveawayPaymentOptions
    | StarPaymentOptions                  StarPaymentOptions.StarPaymentOptions
    | StarRevenueStatistics               StarRevenueStatistics.StarRevenueStatistics
    | StarSubscriptions                   StarSubscriptions.StarSubscriptions
    | StarTransactions                    StarTransactions.StarTransactions
    | StartLiveStoryResult                StartLiveStoryResult.StartLiveStoryResult
    | StatisticalGraph                    StatisticalGraph.StatisticalGraph
    | Sticker                             Sticker.Sticker
    | StickerSet                          StickerSet.StickerSet
    | StickerSets                         StickerSets.StickerSets
    | Stickers                            Stickers.Stickers
    | StorageStatistics                   StorageStatistics.StorageStatistics
    | StorageStatisticsFast               StorageStatisticsFast.StorageStatisticsFast
    | Stories                             Stories.Stories
    | Story                               Story.Story
    | StoryAlbum                          StoryAlbum.StoryAlbum
    | StoryAlbums                         StoryAlbums.StoryAlbums
    | StoryInteractions                   StoryInteractions.StoryInteractions
    | StoryStatistics                     StoryStatistics.StoryStatistics
    | Supergroup                          Supergroup.Supergroup
    | SupergroupFullInfo                  SupergroupFullInfo.SupergroupFullInfo
    | TMeUrls                             TMeUrls.TMeUrls
    | TemporaryPasswordState              TemporaryPasswordState.TemporaryPasswordState
    | TestBytes                           TestBytes.TestBytes
    | TestInt                             TestInt.TestInt
    | TestString                          TestString.TestString
    | TestVectorInt                       TestVectorInt.TestVectorInt
    | TestVectorIntObject                 TestVectorIntObject.TestVectorIntObject
    | TestVectorString                    TestVectorString.TestVectorString
    | TestVectorStringObject              TestVectorStringObject.TestVectorStringObject
    | Text                                Text.Text
    | TextCompositionStyle                TextCompositionStyle.TextCompositionStyle
    | TextCompositionStyleExample         TextCompositionStyleExample.TextCompositionStyleExample
    | TextEntities                        TextEntities.TextEntities
    | TextRanges                          TextRanges.TextRanges
    | TimeZones                           TimeZones.TimeZones
    | TonCenterStreamingApiUrl            TonCenterStreamingApiUrl.TonCenterStreamingApiUrl
    | TonConnectChallenge                 TonConnectChallenge.TonConnectChallenge
    | TonConnectRequests                  TonConnectRequests.TonConnectRequests
    | TonConnectSession                   TonConnectSession.TonConnectSession
    | TonConnectSessionEventId            TonConnectSessionEventId.TonConnectSessionEventId
    | TonConnectSessions                  TonConnectSessions.TonConnectSessions
    | TonNfts                             TonNfts.TonNfts
    | TonTransactions                     TonTransactions.TonTransactions
    | TonWalletCard                       TonWalletCard.TonWalletCard
    | TonWalletOwnershipProofChallenge    TonWalletOwnershipProofChallenge.TonWalletOwnershipProofChallenge
    | TonWalletSecretPhrase               TonWalletSecretPhrase.TonWalletSecretPhrase
    | TonWalletStakingInfo                TonWalletStakingInfo.TonWalletStakingInfo
    | TonWalletStakingTransaction         TonWalletStakingTransaction.TonWalletStakingTransaction
    | TonWalletTransaction                TonWalletTransaction.TonWalletTransaction
    | TonWalletTransactions               TonWalletTransactions.TonWalletTransactions
    | TonWalletTransferResult             TonWalletTransferResult.TonWalletTransferResult
    | TrendingStickerSets                 TrendingStickerSets.TrendingStickerSets
    | Update                              Update.Update
    | Updates                             Updates.Updates
    | UpgradeGiftResult                   UpgradeGiftResult.UpgradeGiftResult
    | UpgradedGift                        UpgradedGift.UpgradedGift
    | UpgradedGiftCollectionNames         UpgradedGiftCollectionNames.UpgradedGiftCollectionNames
    | UpgradedGiftDepositInfo             UpgradedGiftDepositInfo.UpgradedGiftDepositInfo
    | UpgradedGiftValueInfo               UpgradedGiftValueInfo.UpgradedGiftValueInfo
    | User                                User.User
    | UserFullInfo                        UserFullInfo.UserFullInfo
    | UserLink                            UserLink.UserLink
    | UserPrivacySettingRules             UserPrivacySettingRules.UserPrivacySettingRules
    | UserSupportInfo                     UserSupportInfo.UserSupportInfo
    | UserTonWalletAddress                UserTonWalletAddress.UserTonWalletAddress
    | UserTonWalletAddresses              UserTonWalletAddresses.UserTonWalletAddresses
    | Users                               Users.Users
    | ValidatedOrderInfo                  ValidatedOrderInfo.ValidatedOrderInfo
    | VideoMessageAdvertisements          VideoMessageAdvertisements.VideoMessageAdvertisements
    | WalletBotBalance                    WalletBotBalance.WalletBotBalance
    | WebAppInfo                          WebAppInfo.WebAppInfo
    | WebAppUrl                           WebAppUrl.WebAppUrl
    | WebBrowserType                      WebBrowserType.WebBrowserType
    | WebPageInstantView                  WebPageInstantView.WebPageInstantView
    | WidgetPublicData                    WidgetPublicData.WidgetPublicData
    | WidgetQueryAnswer                   WidgetQueryAnswer.WidgetQueryAnswer
 deriving (Eq, Show)

instance I.ShortShow GeneralResult where
  shortShow (AccountTtl v)
    = "AccountTtl" <> " (" <> I.shortShow v <> ")"
  shortShow (AddedProxies v)
    = "AddedProxies" <> " (" <> I.shortShow v <> ")"
  shortShow (AddedProxy v)
    = "AddedProxy" <> " (" <> I.shortShow v <> ")"
  shortShow (AddedReactions v)
    = "AddedReactions" <> " (" <> I.shortShow v <> ")"
  shortShow (AnimatedEmoji v)
    = "AnimatedEmoji" <> " (" <> I.shortShow v <> ")"
  shortShow (Animation v)
    = "Animation" <> " (" <> I.shortShow v <> ")"
  shortShow (Animations v)
    = "Animations" <> " (" <> I.shortShow v <> ")"
  shortShow (ArchiveChatListSettings v)
    = "ArchiveChatListSettings" <> " (" <> I.shortShow v <> ")"
  shortShow (AttachmentMenuBot v)
    = "AttachmentMenuBot" <> " (" <> I.shortShow v <> ")"
  shortShow (Audios v)
    = "Audios" <> " (" <> I.shortShow v <> ")"
  shortShow (AuthenticationCodeInfo v)
    = "AuthenticationCodeInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (AuthorizationState v)
    = "AuthorizationState" <> " (" <> I.shortShow v <> ")"
  shortShow (AutoDownloadSettingsPresets v)
    = "AutoDownloadSettingsPresets" <> " (" <> I.shortShow v <> ")"
  shortShow (AutosaveSettings v)
    = "AutosaveSettings" <> " (" <> I.shortShow v <> ")"
  shortShow (AvailableGifts v)
    = "AvailableGifts" <> " (" <> I.shortShow v <> ")"
  shortShow (AvailableReactions v)
    = "AvailableReactions" <> " (" <> I.shortShow v <> ")"
  shortShow (Background v)
    = "Background" <> " (" <> I.shortShow v <> ")"
  shortShow (Backgrounds v)
    = "Backgrounds" <> " (" <> I.shortShow v <> ")"
  shortShow (BankCardInfo v)
    = "BankCardInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (BasicGroup v)
    = "BasicGroup" <> " (" <> I.shortShow v <> ")"
  shortShow (BasicGroupFullInfo v)
    = "BasicGroupFullInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (BotAccessSettings v)
    = "BotAccessSettings" <> " (" <> I.shortShow v <> ")"
  shortShow (BotCommands v)
    = "BotCommands" <> " (" <> I.shortShow v <> ")"
  shortShow (BotMediaPreview v)
    = "BotMediaPreview" <> " (" <> I.shortShow v <> ")"
  shortShow (BotMediaPreviewInfo v)
    = "BotMediaPreviewInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (BotMediaPreviews v)
    = "BotMediaPreviews" <> " (" <> I.shortShow v <> ")"
  shortShow (BotMenuButton v)
    = "BotMenuButton" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessChatLink v)
    = "BusinessChatLink" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessChatLinkInfo v)
    = "BusinessChatLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessChatLinks v)
    = "BusinessChatLinks" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessConnectedBotInfo v)
    = "BusinessConnectedBotInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessConnection v)
    = "BusinessConnection" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessFeatures v)
    = "BusinessFeatures" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessMessage v)
    = "BusinessMessage" <> " (" <> I.shortShow v <> ")"
  shortShow (BusinessMessages v)
    = "BusinessMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (CallId v)
    = "CallId" <> " (" <> I.shortShow v <> ")"
  shortShow (CallPacketRecoveryModel v)
    = "CallPacketRecoveryModel" <> " (" <> I.shortShow v <> ")"
  shortShow (CallbackQueryAnswer v)
    = "CallbackQueryAnswer" <> " (" <> I.shortShow v <> ")"
  shortShow (CanPostStoryResult v)
    = "CanPostStoryResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CanSendGiftResult v)
    = "CanSendGiftResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CanSendMessageToUserResult v)
    = "CanSendMessageToUserResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CanTransferOwnershipResult v)
    = "CanTransferOwnershipResult" <> " (" <> I.shortShow v <> ")"
  shortShow (Chat v)
    = "Chat" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatActiveStories v)
    = "ChatActiveStories" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatAdministrators v)
    = "ChatAdministrators" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostFeatures v)
    = "ChatBoostFeatures" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostLevelFeatures v)
    = "ChatBoostLevelFeatures" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostLink v)
    = "ChatBoostLink" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostLinkInfo v)
    = "ChatBoostLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostSlots v)
    = "ChatBoostSlots" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatBoostStatus v)
    = "ChatBoostStatus" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatEvents v)
    = "ChatEvents" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolder v)
    = "ChatFolder" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolderIcon v)
    = "ChatFolderIcon" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolderInfo v)
    = "ChatFolderInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolderInviteLink v)
    = "ChatFolderInviteLink" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolderInviteLinkInfo v)
    = "ChatFolderInviteLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatFolderInviteLinks v)
    = "ChatFolderInviteLinks" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatInviteLink v)
    = "ChatInviteLink" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatInviteLinkCounts v)
    = "ChatInviteLinkCounts" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatInviteLinkInfo v)
    = "ChatInviteLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatInviteLinkMembers v)
    = "ChatInviteLinkMembers" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatInviteLinks v)
    = "ChatInviteLinks" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatJoinRequests v)
    = "ChatJoinRequests" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatJoinResult v)
    = "ChatJoinResult" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatLists v)
    = "ChatLists" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatMember v)
    = "ChatMember" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatMembers v)
    = "ChatMembers" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatMessageCounts v)
    = "ChatMessageCounts" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatMessageSenders v)
    = "ChatMessageSenders" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatPhotos v)
    = "ChatPhotos" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatRevenueStatistics v)
    = "ChatRevenueStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatRevenueTransactions v)
    = "ChatRevenueTransactions" <> " (" <> I.shortShow v <> ")"
  shortShow (ChatStatistics v)
    = "ChatStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (Chats v)
    = "Chats" <> " (" <> I.shortShow v <> ")"
  shortShow (CheckChatUsernameResult v)
    = "CheckChatUsernameResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CheckStickerSetNameResult v)
    = "CheckStickerSetNameResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CollectibleItemInfo v)
    = "CollectibleItemInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (Communities v)
    = "Communities" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityAddChatRequests v)
    = "CommunityAddChatRequests" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityAdministrators v)
    = "CommunityAdministrators" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityBannedMembers v)
    = "CommunityBannedMembers" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityFullInfo v)
    = "CommunityFullInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityId v)
    = "CommunityId" <> " (" <> I.shortShow v <> ")"
  shortShow (CommunityMemberChats v)
    = "CommunityMemberChats" <> " (" <> I.shortShow v <> ")"
  shortShow (ConnectedAffiliateProgram v)
    = "ConnectedAffiliateProgram" <> " (" <> I.shortShow v <> ")"
  shortShow (ConnectedAffiliatePrograms v)
    = "ConnectedAffiliatePrograms" <> " (" <> I.shortShow v <> ")"
  shortShow (ConnectedWebsites v)
    = "ConnectedWebsites" <> " (" <> I.shortShow v <> ")"
  shortShow (Count v)
    = "Count" <> " (" <> I.shortShow v <> ")"
  shortShow (Countries v)
    = "Countries" <> " (" <> I.shortShow v <> ")"
  shortShow (CountryInfo v)
    = "CountryInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (CraftGiftResult v)
    = "CraftGiftResult" <> " (" <> I.shortShow v <> ")"
  shortShow (CreatedBasicGroupChat v)
    = "CreatedBasicGroupChat" <> " (" <> I.shortShow v <> ")"
  shortShow (Currencies v)
    = "Currencies" <> " (" <> I.shortShow v <> ")"
  shortShow (CurrencyExchangeRates v)
    = "CurrencyExchangeRates" <> " (" <> I.shortShow v <> ")"
  shortShow (CurrentWeather v)
    = "CurrentWeather" <> " (" <> I.shortShow v <> ")"
  shortShow (CustomRequestResult v)
    = "CustomRequestResult" <> " (" <> I.shortShow v <> ")"
  shortShow (Data v)
    = "Data" <> " (" <> I.shortShow v <> ")"
  shortShow (DatabaseStatistics v)
    = "DatabaseStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (DeepLinkInfo v)
    = "DeepLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (DirectMessagesChatTopic v)
    = "DirectMessagesChatTopic" <> " (" <> I.shortShow v <> ")"
  shortShow (EmailAddressAuthenticationCodeInfo v)
    = "EmailAddressAuthenticationCodeInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (EmojiCategories v)
    = "EmojiCategories" <> " (" <> I.shortShow v <> ")"
  shortShow (EmojiKeywords v)
    = "EmojiKeywords" <> " (" <> I.shortShow v <> ")"
  shortShow (EmojiReaction v)
    = "EmojiReaction" <> " (" <> I.shortShow v <> ")"
  shortShow (EmojiStatusCustomEmojis v)
    = "EmojiStatusCustomEmojis" <> " (" <> I.shortShow v <> ")"
  shortShow (EmojiStatuses v)
    = "EmojiStatuses" <> " (" <> I.shortShow v <> ")"
  shortShow (Emojis v)
    = "Emojis" <> " (" <> I.shortShow v <> ")"
  shortShow (Error v)
    = "Error" <> " (" <> I.shortShow v <> ")"
  shortShow (FailedToAddMembers v)
    = "FailedToAddMembers" <> " (" <> I.shortShow v <> ")"
  shortShow (File v)
    = "File" <> " (" <> I.shortShow v <> ")"
  shortShow (FileDownloadedPrefixSize v)
    = "FileDownloadedPrefixSize" <> " (" <> I.shortShow v <> ")"
  shortShow (FixedText v)
    = "FixedText" <> " (" <> I.shortShow v <> ")"
  shortShow (FormattedText v)
    = "FormattedText" <> " (" <> I.shortShow v <> ")"
  shortShow (ForumTopic v)
    = "ForumTopic" <> " (" <> I.shortShow v <> ")"
  shortShow (ForumTopicInfo v)
    = "ForumTopicInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (ForumTopics v)
    = "ForumTopics" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundAffiliatePrograms v)
    = "FoundAffiliatePrograms" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundChatBoosts v)
    = "FoundChatBoosts" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundChatMessages v)
    = "FoundChatMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundFileDownloads v)
    = "FoundFileDownloads" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundMessages v)
    = "FoundMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundPosition v)
    = "FoundPosition" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundPositions v)
    = "FoundPositions" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundPublicPosts v)
    = "FoundPublicPosts" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundStories v)
    = "FoundStories" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundUsers v)
    = "FoundUsers" <> " (" <> I.shortShow v <> ")"
  shortShow (FoundWebApp v)
    = "FoundWebApp" <> " (" <> I.shortShow v <> ")"
  shortShow (GameHighScores v)
    = "GameHighScores" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftAuctionAcquiredGifts v)
    = "GiftAuctionAcquiredGifts" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftAuctionState v)
    = "GiftAuctionState" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftChatThemes v)
    = "GiftChatThemes" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftCollection v)
    = "GiftCollection" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftCollections v)
    = "GiftCollections" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftOnChainPurchaseOfferTransaction v)
    = "GiftOnChainPurchaseOfferTransaction" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftOnChainSaleTransaction v)
    = "GiftOnChainSaleTransaction" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftResaleResult v)
    = "GiftResaleResult" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftUpgradePreview v)
    = "GiftUpgradePreview" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftUpgradeVariants v)
    = "GiftUpgradeVariants" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftsForCrafting v)
    = "GiftsForCrafting" <> " (" <> I.shortShow v <> ")"
  shortShow (GiftsForResale v)
    = "GiftsForResale" <> " (" <> I.shortShow v <> ")"
  shortShow (GiveawayInfo v)
    = "GiveawayInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (GramRevenueStatistics v)
    = "GramRevenueStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCall v)
    = "GroupCall" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCallId v)
    = "GroupCallId" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCallInfo v)
    = "GroupCallInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCallParticipant v)
    = "GroupCallParticipant" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCallParticipants v)
    = "GroupCallParticipants" <> " (" <> I.shortShow v <> ")"
  shortShow (GroupCallStreams v)
    = "GroupCallStreams" <> " (" <> I.shortShow v <> ")"
  shortShow (Hashtags v)
    = "Hashtags" <> " (" <> I.shortShow v <> ")"
  shortShow (HttpUrl v)
    = "HttpUrl" <> " (" <> I.shortShow v <> ")"
  shortShow (ImportedContacts v)
    = "ImportedContacts" <> " (" <> I.shortShow v <> ")"
  shortShow (InlineMessageId v)
    = "InlineMessageId" <> " (" <> I.shortShow v <> ")"
  shortShow (InlineQueryResults v)
    = "InlineQueryResults" <> " (" <> I.shortShow v <> ")"
  shortShow (InternalLinkType v)
    = "InternalLinkType" <> " (" <> I.shortShow v <> ")"
  shortShow (InviteGroupCallParticipantResult v)
    = "InviteGroupCallParticipantResult" <> " (" <> I.shortShow v <> ")"
  shortShow (JsonValue v)
    = "JsonValue" <> " (" <> I.shortShow v <> ")"
  shortShow (KeyboardButton v)
    = "KeyboardButton" <> " (" <> I.shortShow v <> ")"
  shortShow (LanguagePackInfo v)
    = "LanguagePackInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (LanguagePackStringValue v)
    = "LanguagePackStringValue" <> " (" <> I.shortShow v <> ")"
  shortShow (LanguagePackStrings v)
    = "LanguagePackStrings" <> " (" <> I.shortShow v <> ")"
  shortShow (LinkPreview v)
    = "LinkPreview" <> " (" <> I.shortShow v <> ")"
  shortShow (LiveStoryDonors v)
    = "LiveStoryDonors" <> " (" <> I.shortShow v <> ")"
  shortShow (LocalizationTargetInfo v)
    = "LocalizationTargetInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (LogStream v)
    = "LogStream" <> " (" <> I.shortShow v <> ")"
  shortShow (LogTags v)
    = "LogTags" <> " (" <> I.shortShow v <> ")"
  shortShow (LogVerbosityLevel v)
    = "LogVerbosityLevel" <> " (" <> I.shortShow v <> ")"
  shortShow (LoginUrlInfo v)
    = "LoginUrlInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (MainWebApp v)
    = "MainWebApp" <> " (" <> I.shortShow v <> ")"
  shortShow (Message v)
    = "Message" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageAutoDeleteTime v)
    = "MessageAutoDeleteTime" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageCalendar v)
    = "MessageCalendar" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageEffect v)
    = "MessageEffect" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageFileType v)
    = "MessageFileType" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageLink v)
    = "MessageLink" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageLinkInfo v)
    = "MessageLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (MessagePositions v)
    = "MessagePositions" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageProperties v)
    = "MessageProperties" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageReadDate v)
    = "MessageReadDate" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageSender v)
    = "MessageSender" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageSenders v)
    = "MessageSenders" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageStatistics v)
    = "MessageStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageThreadInfo v)
    = "MessageThreadInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (MessageViewers v)
    = "MessageViewers" <> " (" <> I.shortShow v <> ")"
  shortShow (Messages v)
    = "Messages" <> " (" <> I.shortShow v <> ")"
  shortShow (NetworkStatistics v)
    = "NetworkStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (NewChatPrivacySettings v)
    = "NewChatPrivacySettings" <> " (" <> I.shortShow v <> ")"
  shortShow (NewsfeedInterestCategories v)
    = "NewsfeedInterestCategories" <> " (" <> I.shortShow v <> ")"
  shortShow (NewsfeedRecommendations v)
    = "NewsfeedRecommendations" <> " (" <> I.shortShow v <> ")"
  shortShow (NewsfeedSponsoredMessages v)
    = "NewsfeedSponsoredMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (NotificationSound v)
    = "NotificationSound" <> " (" <> I.shortShow v <> ")"
  shortShow (NotificationSounds v)
    = "NotificationSounds" <> " (" <> I.shortShow v <> ")"
  shortShow (OauthLinkInfo v)
    = "OauthLinkInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (Ok v)
    = "Ok" <> " (" <> I.shortShow v <> ")"
  shortShow (OnRampPaymentAvailability v)
    = "OnRampPaymentAvailability" <> " (" <> I.shortShow v <> ")"
  shortShow (OnRampPaymentLimits v)
    = "OnRampPaymentLimits" <> " (" <> I.shortShow v <> ")"
  shortShow (OnRampPaymentQuote v)
    = "OnRampPaymentQuote" <> " (" <> I.shortShow v <> ")"
  shortShow (OnRampPaymentSession v)
    = "OnRampPaymentSession" <> " (" <> I.shortShow v <> ")"
  shortShow (OnRampProviders v)
    = "OnRampProviders" <> " (" <> I.shortShow v <> ")"
  shortShow (OptionValue v)
    = "OptionValue" <> " (" <> I.shortShow v <> ")"
  shortShow (OrderInfo v)
    = "OrderInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (Outline v)
    = "Outline" <> " (" <> I.shortShow v <> ")"
  shortShow (Passkey v)
    = "Passkey" <> " (" <> I.shortShow v <> ")"
  shortShow (Passkeys v)
    = "Passkeys" <> " (" <> I.shortShow v <> ")"
  shortShow (PassportAuthorizationForm v)
    = "PassportAuthorizationForm" <> " (" <> I.shortShow v <> ")"
  shortShow (PassportElement v)
    = "PassportElement" <> " (" <> I.shortShow v <> ")"
  shortShow (PassportElements v)
    = "PassportElements" <> " (" <> I.shortShow v <> ")"
  shortShow (PassportElementsWithErrors v)
    = "PassportElementsWithErrors" <> " (" <> I.shortShow v <> ")"
  shortShow (PasswordState v)
    = "PasswordState" <> " (" <> I.shortShow v <> ")"
  shortShow (PaymentForm v)
    = "PaymentForm" <> " (" <> I.shortShow v <> ")"
  shortShow (PaymentReceipt v)
    = "PaymentReceipt" <> " (" <> I.shortShow v <> ")"
  shortShow (PaymentResult v)
    = "PaymentResult" <> " (" <> I.shortShow v <> ")"
  shortShow (PhoneNumberInfo v)
    = "PhoneNumberInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (PollOptionProperties v)
    = "PollOptionProperties" <> " (" <> I.shortShow v <> ")"
  shortShow (PollVoteStatistics v)
    = "PollVoteStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (PollVoters v)
    = "PollVoters" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumFeatures v)
    = "PremiumFeatures" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumGiftCodeInfo v)
    = "PremiumGiftCodeInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumGiftPaymentOptions v)
    = "PremiumGiftPaymentOptions" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumGiveawayPaymentOptions v)
    = "PremiumGiveawayPaymentOptions" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumLimit v)
    = "PremiumLimit" <> " (" <> I.shortShow v <> ")"
  shortShow (PremiumState v)
    = "PremiumState" <> " (" <> I.shortShow v <> ")"
  shortShow (PreparedInlineMessage v)
    = "PreparedInlineMessage" <> " (" <> I.shortShow v <> ")"
  shortShow (PreparedInlineMessageId v)
    = "PreparedInlineMessageId" <> " (" <> I.shortShow v <> ")"
  shortShow (ProfileShareThemeBackdrops v)
    = "ProfileShareThemeBackdrops" <> " (" <> I.shortShow v <> ")"
  shortShow (PublicForwards v)
    = "PublicForwards" <> " (" <> I.shortShow v <> ")"
  shortShow (PublicPostSearchLimits v)
    = "PublicPostSearchLimits" <> " (" <> I.shortShow v <> ")"
  shortShow (PushReceiverId v)
    = "PushReceiverId" <> " (" <> I.shortShow v <> ")"
  shortShow (QuickReplyMessage v)
    = "QuickReplyMessage" <> " (" <> I.shortShow v <> ")"
  shortShow (QuickReplyMessages v)
    = "QuickReplyMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (ReadDatePrivacySettings v)
    = "ReadDatePrivacySettings" <> " (" <> I.shortShow v <> ")"
  shortShow (ReceivedGift v)
    = "ReceivedGift" <> " (" <> I.shortShow v <> ")"
  shortShow (ReceivedGifts v)
    = "ReceivedGifts" <> " (" <> I.shortShow v <> ")"
  shortShow (RecommendedChatFolders v)
    = "RecommendedChatFolders" <> " (" <> I.shortShow v <> ")"
  shortShow (RecoveryEmailAddress v)
    = "RecoveryEmailAddress" <> " (" <> I.shortShow v <> ")"
  shortShow (ReportChatResult v)
    = "ReportChatResult" <> " (" <> I.shortShow v <> ")"
  shortShow (ReportSponsoredResult v)
    = "ReportSponsoredResult" <> " (" <> I.shortShow v <> ")"
  shortShow (ReportStoryResult v)
    = "ReportStoryResult" <> " (" <> I.shortShow v <> ")"
  shortShow (ResetPasswordResult v)
    = "ResetPasswordResult" <> " (" <> I.shortShow v <> ")"
  shortShow (RichMessage v)
    = "RichMessage" <> " (" <> I.shortShow v <> ")"
  shortShow (RtmpUrl v)
    = "RtmpUrl" <> " (" <> I.shortShow v <> ")"
  shortShow (SavedMessagesTags v)
    = "SavedMessagesTags" <> " (" <> I.shortShow v <> ")"
  shortShow (ScopeNotificationSettings v)
    = "ScopeNotificationSettings" <> " (" <> I.shortShow v <> ")"
  shortShow (Seconds v)
    = "Seconds" <> " (" <> I.shortShow v <> ")"
  shortShow (SecretChat v)
    = "SecretChat" <> " (" <> I.shortShow v <> ")"
  shortShow (Session v)
    = "Session" <> " (" <> I.shortShow v <> ")"
  shortShow (Sessions v)
    = "Sessions" <> " (" <> I.shortShow v <> ")"
  shortShow (SpeechRecognitionLanguages v)
    = "SpeechRecognitionLanguages" <> " (" <> I.shortShow v <> ")"
  shortShow (SpeechRecognitionModels v)
    = "SpeechRecognitionModels" <> " (" <> I.shortShow v <> ")"
  shortShow (SponsoredChats v)
    = "SponsoredChats" <> " (" <> I.shortShow v <> ")"
  shortShow (SponsoredMessages v)
    = "SponsoredMessages" <> " (" <> I.shortShow v <> ")"
  shortShow (StakeDiceState v)
    = "StakeDiceState" <> " (" <> I.shortShow v <> ")"
  shortShow (StarAmount v)
    = "StarAmount" <> " (" <> I.shortShow v <> ")"
  shortShow (StarCount v)
    = "StarCount" <> " (" <> I.shortShow v <> ")"
  shortShow (StarGiveawayPaymentOptions v)
    = "StarGiveawayPaymentOptions" <> " (" <> I.shortShow v <> ")"
  shortShow (StarPaymentOptions v)
    = "StarPaymentOptions" <> " (" <> I.shortShow v <> ")"
  shortShow (StarRevenueStatistics v)
    = "StarRevenueStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (StarSubscriptions v)
    = "StarSubscriptions" <> " (" <> I.shortShow v <> ")"
  shortShow (StarTransactions v)
    = "StarTransactions" <> " (" <> I.shortShow v <> ")"
  shortShow (StartLiveStoryResult v)
    = "StartLiveStoryResult" <> " (" <> I.shortShow v <> ")"
  shortShow (StatisticalGraph v)
    = "StatisticalGraph" <> " (" <> I.shortShow v <> ")"
  shortShow (Sticker v)
    = "Sticker" <> " (" <> I.shortShow v <> ")"
  shortShow (StickerSet v)
    = "StickerSet" <> " (" <> I.shortShow v <> ")"
  shortShow (StickerSets v)
    = "StickerSets" <> " (" <> I.shortShow v <> ")"
  shortShow (Stickers v)
    = "Stickers" <> " (" <> I.shortShow v <> ")"
  shortShow (StorageStatistics v)
    = "StorageStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (StorageStatisticsFast v)
    = "StorageStatisticsFast" <> " (" <> I.shortShow v <> ")"
  shortShow (Stories v)
    = "Stories" <> " (" <> I.shortShow v <> ")"
  shortShow (Story v)
    = "Story" <> " (" <> I.shortShow v <> ")"
  shortShow (StoryAlbum v)
    = "StoryAlbum" <> " (" <> I.shortShow v <> ")"
  shortShow (StoryAlbums v)
    = "StoryAlbums" <> " (" <> I.shortShow v <> ")"
  shortShow (StoryInteractions v)
    = "StoryInteractions" <> " (" <> I.shortShow v <> ")"
  shortShow (StoryStatistics v)
    = "StoryStatistics" <> " (" <> I.shortShow v <> ")"
  shortShow (Supergroup v)
    = "Supergroup" <> " (" <> I.shortShow v <> ")"
  shortShow (SupergroupFullInfo v)
    = "SupergroupFullInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (TMeUrls v)
    = "TMeUrls" <> " (" <> I.shortShow v <> ")"
  shortShow (TemporaryPasswordState v)
    = "TemporaryPasswordState" <> " (" <> I.shortShow v <> ")"
  shortShow (TestBytes v)
    = "TestBytes" <> " (" <> I.shortShow v <> ")"
  shortShow (TestInt v)
    = "TestInt" <> " (" <> I.shortShow v <> ")"
  shortShow (TestString v)
    = "TestString" <> " (" <> I.shortShow v <> ")"
  shortShow (TestVectorInt v)
    = "TestVectorInt" <> " (" <> I.shortShow v <> ")"
  shortShow (TestVectorIntObject v)
    = "TestVectorIntObject" <> " (" <> I.shortShow v <> ")"
  shortShow (TestVectorString v)
    = "TestVectorString" <> " (" <> I.shortShow v <> ")"
  shortShow (TestVectorStringObject v)
    = "TestVectorStringObject" <> " (" <> I.shortShow v <> ")"
  shortShow (Text v)
    = "Text" <> " (" <> I.shortShow v <> ")"
  shortShow (TextCompositionStyle v)
    = "TextCompositionStyle" <> " (" <> I.shortShow v <> ")"
  shortShow (TextCompositionStyleExample v)
    = "TextCompositionStyleExample" <> " (" <> I.shortShow v <> ")"
  shortShow (TextEntities v)
    = "TextEntities" <> " (" <> I.shortShow v <> ")"
  shortShow (TextRanges v)
    = "TextRanges" <> " (" <> I.shortShow v <> ")"
  shortShow (TimeZones v)
    = "TimeZones" <> " (" <> I.shortShow v <> ")"
  shortShow (TonCenterStreamingApiUrl v)
    = "TonCenterStreamingApiUrl" <> " (" <> I.shortShow v <> ")"
  shortShow (TonConnectChallenge v)
    = "TonConnectChallenge" <> " (" <> I.shortShow v <> ")"
  shortShow (TonConnectRequests v)
    = "TonConnectRequests" <> " (" <> I.shortShow v <> ")"
  shortShow (TonConnectSession v)
    = "TonConnectSession" <> " (" <> I.shortShow v <> ")"
  shortShow (TonConnectSessionEventId v)
    = "TonConnectSessionEventId" <> " (" <> I.shortShow v <> ")"
  shortShow (TonConnectSessions v)
    = "TonConnectSessions" <> " (" <> I.shortShow v <> ")"
  shortShow (TonNfts v)
    = "TonNfts" <> " (" <> I.shortShow v <> ")"
  shortShow (TonTransactions v)
    = "TonTransactions" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletCard v)
    = "TonWalletCard" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletOwnershipProofChallenge v)
    = "TonWalletOwnershipProofChallenge" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletSecretPhrase v)
    = "TonWalletSecretPhrase" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletStakingInfo v)
    = "TonWalletStakingInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletStakingTransaction v)
    = "TonWalletStakingTransaction" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletTransaction v)
    = "TonWalletTransaction" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletTransactions v)
    = "TonWalletTransactions" <> " (" <> I.shortShow v <> ")"
  shortShow (TonWalletTransferResult v)
    = "TonWalletTransferResult" <> " (" <> I.shortShow v <> ")"
  shortShow (TrendingStickerSets v)
    = "TrendingStickerSets" <> " (" <> I.shortShow v <> ")"
  shortShow (Update v)
    = "Update" <> " (" <> I.shortShow v <> ")"
  shortShow (Updates v)
    = "Updates" <> " (" <> I.shortShow v <> ")"
  shortShow (UpgradeGiftResult v)
    = "UpgradeGiftResult" <> " (" <> I.shortShow v <> ")"
  shortShow (UpgradedGift v)
    = "UpgradedGift" <> " (" <> I.shortShow v <> ")"
  shortShow (UpgradedGiftCollectionNames v)
    = "UpgradedGiftCollectionNames" <> " (" <> I.shortShow v <> ")"
  shortShow (UpgradedGiftDepositInfo v)
    = "UpgradedGiftDepositInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (UpgradedGiftValueInfo v)
    = "UpgradedGiftValueInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (User v)
    = "User" <> " (" <> I.shortShow v <> ")"
  shortShow (UserFullInfo v)
    = "UserFullInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (UserLink v)
    = "UserLink" <> " (" <> I.shortShow v <> ")"
  shortShow (UserPrivacySettingRules v)
    = "UserPrivacySettingRules" <> " (" <> I.shortShow v <> ")"
  shortShow (UserSupportInfo v)
    = "UserSupportInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (UserTonWalletAddress v)
    = "UserTonWalletAddress" <> " (" <> I.shortShow v <> ")"
  shortShow (UserTonWalletAddresses v)
    = "UserTonWalletAddresses" <> " (" <> I.shortShow v <> ")"
  shortShow (Users v)
    = "Users" <> " (" <> I.shortShow v <> ")"
  shortShow (ValidatedOrderInfo v)
    = "ValidatedOrderInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (VideoMessageAdvertisements v)
    = "VideoMessageAdvertisements" <> " (" <> I.shortShow v <> ")"
  shortShow (WalletBotBalance v)
    = "WalletBotBalance" <> " (" <> I.shortShow v <> ")"
  shortShow (WebAppInfo v)
    = "WebAppInfo" <> " (" <> I.shortShow v <> ")"
  shortShow (WebAppUrl v)
    = "WebAppUrl" <> " (" <> I.shortShow v <> ")"
  shortShow (WebBrowserType v)
    = "WebBrowserType" <> " (" <> I.shortShow v <> ")"
  shortShow (WebPageInstantView v)
    = "WebPageInstantView" <> " (" <> I.shortShow v <> ")"
  shortShow (WidgetPublicData v)
    = "WidgetPublicData" <> " (" <> I.shortShow v <> ")"
  shortShow (WidgetQueryAnswer v)
    = "WidgetQueryAnswer" <> " (" <> I.shortShow v <> ")"

instance T.FromJSON GeneralResult where
 parseJSON v =
        ( AccountTtl                           <$> parseJSON v )
    <|> ( AddedProxies                         <$> parseJSON v )
    <|> ( AddedProxy                           <$> parseJSON v )
    <|> ( AddedReactions                       <$> parseJSON v )
    <|> ( AnimatedEmoji                        <$> parseJSON v )
    <|> ( Animation                            <$> parseJSON v )
    <|> ( Animations                           <$> parseJSON v )
    <|> ( ArchiveChatListSettings              <$> parseJSON v )
    <|> ( AttachmentMenuBot                    <$> parseJSON v )
    <|> ( Audios                               <$> parseJSON v )
    <|> ( AuthenticationCodeInfo               <$> parseJSON v )
    <|> ( AuthorizationState                   <$> parseJSON v )
    <|> ( AutoDownloadSettingsPresets          <$> parseJSON v )
    <|> ( AutosaveSettings                     <$> parseJSON v )
    <|> ( AvailableGifts                       <$> parseJSON v )
    <|> ( AvailableReactions                   <$> parseJSON v )
    <|> ( Background                           <$> parseJSON v )
    <|> ( Backgrounds                          <$> parseJSON v )
    <|> ( BankCardInfo                         <$> parseJSON v )
    <|> ( BasicGroup                           <$> parseJSON v )
    <|> ( BasicGroupFullInfo                   <$> parseJSON v )
    <|> ( BotAccessSettings                    <$> parseJSON v )
    <|> ( BotCommands                          <$> parseJSON v )
    <|> ( BotMediaPreview                      <$> parseJSON v )
    <|> ( BotMediaPreviewInfo                  <$> parseJSON v )
    <|> ( BotMediaPreviews                     <$> parseJSON v )
    <|> ( BotMenuButton                        <$> parseJSON v )
    <|> ( BusinessChatLink                     <$> parseJSON v )
    <|> ( BusinessChatLinkInfo                 <$> parseJSON v )
    <|> ( BusinessChatLinks                    <$> parseJSON v )
    <|> ( BusinessConnectedBotInfo             <$> parseJSON v )
    <|> ( BusinessConnection                   <$> parseJSON v )
    <|> ( BusinessFeatures                     <$> parseJSON v )
    <|> ( BusinessMessage                      <$> parseJSON v )
    <|> ( BusinessMessages                     <$> parseJSON v )
    <|> ( CallId                               <$> parseJSON v )
    <|> ( CallPacketRecoveryModel              <$> parseJSON v )
    <|> ( CallbackQueryAnswer                  <$> parseJSON v )
    <|> ( CanPostStoryResult                   <$> parseJSON v )
    <|> ( CanSendGiftResult                    <$> parseJSON v )
    <|> ( CanSendMessageToUserResult           <$> parseJSON v )
    <|> ( CanTransferOwnershipResult           <$> parseJSON v )
    <|> ( Chat                                 <$> parseJSON v )
    <|> ( ChatActiveStories                    <$> parseJSON v )
    <|> ( ChatAdministrators                   <$> parseJSON v )
    <|> ( ChatBoostFeatures                    <$> parseJSON v )
    <|> ( ChatBoostLevelFeatures               <$> parseJSON v )
    <|> ( ChatBoostLink                        <$> parseJSON v )
    <|> ( ChatBoostLinkInfo                    <$> parseJSON v )
    <|> ( ChatBoostSlots                       <$> parseJSON v )
    <|> ( ChatBoostStatus                      <$> parseJSON v )
    <|> ( ChatEvents                           <$> parseJSON v )
    <|> ( ChatFolder                           <$> parseJSON v )
    <|> ( ChatFolderIcon                       <$> parseJSON v )
    <|> ( ChatFolderInfo                       <$> parseJSON v )
    <|> ( ChatFolderInviteLink                 <$> parseJSON v )
    <|> ( ChatFolderInviteLinkInfo             <$> parseJSON v )
    <|> ( ChatFolderInviteLinks                <$> parseJSON v )
    <|> ( ChatInviteLink                       <$> parseJSON v )
    <|> ( ChatInviteLinkCounts                 <$> parseJSON v )
    <|> ( ChatInviteLinkInfo                   <$> parseJSON v )
    <|> ( ChatInviteLinkMembers                <$> parseJSON v )
    <|> ( ChatInviteLinks                      <$> parseJSON v )
    <|> ( ChatJoinRequests                     <$> parseJSON v )
    <|> ( ChatJoinResult                       <$> parseJSON v )
    <|> ( ChatLists                            <$> parseJSON v )
    <|> ( ChatMember                           <$> parseJSON v )
    <|> ( ChatMembers                          <$> parseJSON v )
    <|> ( ChatMessageCounts                    <$> parseJSON v )
    <|> ( ChatMessageSenders                   <$> parseJSON v )
    <|> ( ChatPhotos                           <$> parseJSON v )
    <|> ( ChatRevenueStatistics                <$> parseJSON v )
    <|> ( ChatRevenueTransactions              <$> parseJSON v )
    <|> ( ChatStatistics                       <$> parseJSON v )
    <|> ( Chats                                <$> parseJSON v )
    <|> ( CheckChatUsernameResult              <$> parseJSON v )
    <|> ( CheckStickerSetNameResult            <$> parseJSON v )
    <|> ( CollectibleItemInfo                  <$> parseJSON v )
    <|> ( Communities                          <$> parseJSON v )
    <|> ( CommunityAddChatRequests             <$> parseJSON v )
    <|> ( CommunityAdministrators              <$> parseJSON v )
    <|> ( CommunityBannedMembers               <$> parseJSON v )
    <|> ( CommunityFullInfo                    <$> parseJSON v )
    <|> ( CommunityId                          <$> parseJSON v )
    <|> ( CommunityMemberChats                 <$> parseJSON v )
    <|> ( ConnectedAffiliateProgram            <$> parseJSON v )
    <|> ( ConnectedAffiliatePrograms           <$> parseJSON v )
    <|> ( ConnectedWebsites                    <$> parseJSON v )
    <|> ( Count                                <$> parseJSON v )
    <|> ( Countries                            <$> parseJSON v )
    <|> ( CountryInfo                          <$> parseJSON v )
    <|> ( CraftGiftResult                      <$> parseJSON v )
    <|> ( CreatedBasicGroupChat                <$> parseJSON v )
    <|> ( Currencies                           <$> parseJSON v )
    <|> ( CurrencyExchangeRates                <$> parseJSON v )
    <|> ( CurrentWeather                       <$> parseJSON v )
    <|> ( CustomRequestResult                  <$> parseJSON v )
    <|> ( Data                                 <$> parseJSON v )
    <|> ( DatabaseStatistics                   <$> parseJSON v )
    <|> ( DeepLinkInfo                         <$> parseJSON v )
    <|> ( DirectMessagesChatTopic              <$> parseJSON v )
    <|> ( EmailAddressAuthenticationCodeInfo   <$> parseJSON v )
    <|> ( EmojiCategories                      <$> parseJSON v )
    <|> ( EmojiKeywords                        <$> parseJSON v )
    <|> ( EmojiReaction                        <$> parseJSON v )
    <|> ( EmojiStatusCustomEmojis              <$> parseJSON v )
    <|> ( EmojiStatuses                        <$> parseJSON v )
    <|> ( Emojis                               <$> parseJSON v )
    <|> ( Error                                <$> parseJSON v )
    <|> ( FailedToAddMembers                   <$> parseJSON v )
    <|> ( File                                 <$> parseJSON v )
    <|> ( FileDownloadedPrefixSize             <$> parseJSON v )
    <|> ( FixedText                            <$> parseJSON v )
    <|> ( FormattedText                        <$> parseJSON v )
    <|> ( ForumTopic                           <$> parseJSON v )
    <|> ( ForumTopicInfo                       <$> parseJSON v )
    <|> ( ForumTopics                          <$> parseJSON v )
    <|> ( FoundAffiliatePrograms               <$> parseJSON v )
    <|> ( FoundChatBoosts                      <$> parseJSON v )
    <|> ( FoundChatMessages                    <$> parseJSON v )
    <|> ( FoundFileDownloads                   <$> parseJSON v )
    <|> ( FoundMessages                        <$> parseJSON v )
    <|> ( FoundPosition                        <$> parseJSON v )
    <|> ( FoundPositions                       <$> parseJSON v )
    <|> ( FoundPublicPosts                     <$> parseJSON v )
    <|> ( FoundStories                         <$> parseJSON v )
    <|> ( FoundUsers                           <$> parseJSON v )
    <|> ( FoundWebApp                          <$> parseJSON v )
    <|> ( GameHighScores                       <$> parseJSON v )
    <|> ( GiftAuctionAcquiredGifts             <$> parseJSON v )
    <|> ( GiftAuctionState                     <$> parseJSON v )
    <|> ( GiftChatThemes                       <$> parseJSON v )
    <|> ( GiftCollection                       <$> parseJSON v )
    <|> ( GiftCollections                      <$> parseJSON v )
    <|> ( GiftOnChainPurchaseOfferTransaction  <$> parseJSON v )
    <|> ( GiftOnChainSaleTransaction           <$> parseJSON v )
    <|> ( GiftResaleResult                     <$> parseJSON v )
    <|> ( GiftUpgradePreview                   <$> parseJSON v )
    <|> ( GiftUpgradeVariants                  <$> parseJSON v )
    <|> ( GiftsForCrafting                     <$> parseJSON v )
    <|> ( GiftsForResale                       <$> parseJSON v )
    <|> ( GiveawayInfo                         <$> parseJSON v )
    <|> ( GramRevenueStatistics                <$> parseJSON v )
    <|> ( GroupCall                            <$> parseJSON v )
    <|> ( GroupCallId                          <$> parseJSON v )
    <|> ( GroupCallInfo                        <$> parseJSON v )
    <|> ( GroupCallParticipant                 <$> parseJSON v )
    <|> ( GroupCallParticipants                <$> parseJSON v )
    <|> ( GroupCallStreams                     <$> parseJSON v )
    <|> ( Hashtags                             <$> parseJSON v )
    <|> ( HttpUrl                              <$> parseJSON v )
    <|> ( ImportedContacts                     <$> parseJSON v )
    <|> ( InlineMessageId                      <$> parseJSON v )
    <|> ( InlineQueryResults                   <$> parseJSON v )
    <|> ( InternalLinkType                     <$> parseJSON v )
    <|> ( InviteGroupCallParticipantResult     <$> parseJSON v )
    <|> ( JsonValue                            <$> parseJSON v )
    <|> ( KeyboardButton                       <$> parseJSON v )
    <|> ( LanguagePackInfo                     <$> parseJSON v )
    <|> ( LanguagePackStringValue              <$> parseJSON v )
    <|> ( LanguagePackStrings                  <$> parseJSON v )
    <|> ( LinkPreview                          <$> parseJSON v )
    <|> ( LiveStoryDonors                      <$> parseJSON v )
    <|> ( LocalizationTargetInfo               <$> parseJSON v )
    <|> ( LogStream                            <$> parseJSON v )
    <|> ( LogTags                              <$> parseJSON v )
    <|> ( LogVerbosityLevel                    <$> parseJSON v )
    <|> ( LoginUrlInfo                         <$> parseJSON v )
    <|> ( MainWebApp                           <$> parseJSON v )
    <|> ( Message                              <$> parseJSON v )
    <|> ( MessageAutoDeleteTime                <$> parseJSON v )
    <|> ( MessageCalendar                      <$> parseJSON v )
    <|> ( MessageEffect                        <$> parseJSON v )
    <|> ( MessageFileType                      <$> parseJSON v )
    <|> ( MessageLink                          <$> parseJSON v )
    <|> ( MessageLinkInfo                      <$> parseJSON v )
    <|> ( MessagePositions                     <$> parseJSON v )
    <|> ( MessageProperties                    <$> parseJSON v )
    <|> ( MessageReadDate                      <$> parseJSON v )
    <|> ( MessageSender                        <$> parseJSON v )
    <|> ( MessageSenders                       <$> parseJSON v )
    <|> ( MessageStatistics                    <$> parseJSON v )
    <|> ( MessageThreadInfo                    <$> parseJSON v )
    <|> ( MessageViewers                       <$> parseJSON v )
    <|> ( Messages                             <$> parseJSON v )
    <|> ( NetworkStatistics                    <$> parseJSON v )
    <|> ( NewChatPrivacySettings               <$> parseJSON v )
    <|> ( NewsfeedInterestCategories           <$> parseJSON v )
    <|> ( NewsfeedRecommendations              <$> parseJSON v )
    <|> ( NewsfeedSponsoredMessages            <$> parseJSON v )
    <|> ( NotificationSound                    <$> parseJSON v )
    <|> ( NotificationSounds                   <$> parseJSON v )
    <|> ( OauthLinkInfo                        <$> parseJSON v )
    <|> ( Ok                                   <$> parseJSON v )
    <|> ( OnRampPaymentAvailability            <$> parseJSON v )
    <|> ( OnRampPaymentLimits                  <$> parseJSON v )
    <|> ( OnRampPaymentQuote                   <$> parseJSON v )
    <|> ( OnRampPaymentSession                 <$> parseJSON v )
    <|> ( OnRampProviders                      <$> parseJSON v )
    <|> ( OptionValue                          <$> parseJSON v )
    <|> ( OrderInfo                            <$> parseJSON v )
    <|> ( Outline                              <$> parseJSON v )
    <|> ( Passkey                              <$> parseJSON v )
    <|> ( Passkeys                             <$> parseJSON v )
    <|> ( PassportAuthorizationForm            <$> parseJSON v )
    <|> ( PassportElement                      <$> parseJSON v )
    <|> ( PassportElements                     <$> parseJSON v )
    <|> ( PassportElementsWithErrors           <$> parseJSON v )
    <|> ( PasswordState                        <$> parseJSON v )
    <|> ( PaymentForm                          <$> parseJSON v )
    <|> ( PaymentReceipt                       <$> parseJSON v )
    <|> ( PaymentResult                        <$> parseJSON v )
    <|> ( PhoneNumberInfo                      <$> parseJSON v )
    <|> ( PollOptionProperties                 <$> parseJSON v )
    <|> ( PollVoteStatistics                   <$> parseJSON v )
    <|> ( PollVoters                           <$> parseJSON v )
    <|> ( PremiumFeatures                      <$> parseJSON v )
    <|> ( PremiumGiftCodeInfo                  <$> parseJSON v )
    <|> ( PremiumGiftPaymentOptions            <$> parseJSON v )
    <|> ( PremiumGiveawayPaymentOptions        <$> parseJSON v )
    <|> ( PremiumLimit                         <$> parseJSON v )
    <|> ( PremiumState                         <$> parseJSON v )
    <|> ( PreparedInlineMessage                <$> parseJSON v )
    <|> ( PreparedInlineMessageId              <$> parseJSON v )
    <|> ( ProfileShareThemeBackdrops           <$> parseJSON v )
    <|> ( PublicForwards                       <$> parseJSON v )
    <|> ( PublicPostSearchLimits               <$> parseJSON v )
    <|> ( PushReceiverId                       <$> parseJSON v )
    <|> ( QuickReplyMessage                    <$> parseJSON v )
    <|> ( QuickReplyMessages                   <$> parseJSON v )
    <|> ( ReadDatePrivacySettings              <$> parseJSON v )
    <|> ( ReceivedGift                         <$> parseJSON v )
    <|> ( ReceivedGifts                        <$> parseJSON v )
    <|> ( RecommendedChatFolders               <$> parseJSON v )
    <|> ( RecoveryEmailAddress                 <$> parseJSON v )
    <|> ( ReportChatResult                     <$> parseJSON v )
    <|> ( ReportSponsoredResult                <$> parseJSON v )
    <|> ( ReportStoryResult                    <$> parseJSON v )
    <|> ( ResetPasswordResult                  <$> parseJSON v )
    <|> ( RichMessage                          <$> parseJSON v )
    <|> ( RtmpUrl                              <$> parseJSON v )
    <|> ( SavedMessagesTags                    <$> parseJSON v )
    <|> ( ScopeNotificationSettings            <$> parseJSON v )
    <|> ( Seconds                              <$> parseJSON v )
    <|> ( SecretChat                           <$> parseJSON v )
    <|> ( Session                              <$> parseJSON v )
    <|> ( Sessions                             <$> parseJSON v )
    <|> ( SpeechRecognitionLanguages           <$> parseJSON v )
    <|> ( SpeechRecognitionModels              <$> parseJSON v )
    <|> ( SponsoredChats                       <$> parseJSON v )
    <|> ( SponsoredMessages                    <$> parseJSON v )
    <|> ( StakeDiceState                       <$> parseJSON v )
    <|> ( StarAmount                           <$> parseJSON v )
    <|> ( StarCount                            <$> parseJSON v )
    <|> ( StarGiveawayPaymentOptions           <$> parseJSON v )
    <|> ( StarPaymentOptions                   <$> parseJSON v )
    <|> ( StarRevenueStatistics                <$> parseJSON v )
    <|> ( StarSubscriptions                    <$> parseJSON v )
    <|> ( StarTransactions                     <$> parseJSON v )
    <|> ( StartLiveStoryResult                 <$> parseJSON v )
    <|> ( StatisticalGraph                     <$> parseJSON v )
    <|> ( Sticker                              <$> parseJSON v )
    <|> ( StickerSet                           <$> parseJSON v )
    <|> ( StickerSets                          <$> parseJSON v )
    <|> ( Stickers                             <$> parseJSON v )
    <|> ( StorageStatistics                    <$> parseJSON v )
    <|> ( StorageStatisticsFast                <$> parseJSON v )
    <|> ( Stories                              <$> parseJSON v )
    <|> ( Story                                <$> parseJSON v )
    <|> ( StoryAlbum                           <$> parseJSON v )
    <|> ( StoryAlbums                          <$> parseJSON v )
    <|> ( StoryInteractions                    <$> parseJSON v )
    <|> ( StoryStatistics                      <$> parseJSON v )
    <|> ( Supergroup                           <$> parseJSON v )
    <|> ( SupergroupFullInfo                   <$> parseJSON v )
    <|> ( TMeUrls                              <$> parseJSON v )
    <|> ( TemporaryPasswordState               <$> parseJSON v )
    <|> ( TestBytes                            <$> parseJSON v )
    <|> ( TestInt                              <$> parseJSON v )
    <|> ( TestString                           <$> parseJSON v )
    <|> ( TestVectorInt                        <$> parseJSON v )
    <|> ( TestVectorIntObject                  <$> parseJSON v )
    <|> ( TestVectorString                     <$> parseJSON v )
    <|> ( TestVectorStringObject               <$> parseJSON v )
    <|> ( Text                                 <$> parseJSON v )
    <|> ( TextCompositionStyle                 <$> parseJSON v )
    <|> ( TextCompositionStyleExample          <$> parseJSON v )
    <|> ( TextEntities                         <$> parseJSON v )
    <|> ( TextRanges                           <$> parseJSON v )
    <|> ( TimeZones                            <$> parseJSON v )
    <|> ( TonCenterStreamingApiUrl             <$> parseJSON v )
    <|> ( TonConnectChallenge                  <$> parseJSON v )
    <|> ( TonConnectRequests                   <$> parseJSON v )
    <|> ( TonConnectSession                    <$> parseJSON v )
    <|> ( TonConnectSessionEventId             <$> parseJSON v )
    <|> ( TonConnectSessions                   <$> parseJSON v )
    <|> ( TonNfts                              <$> parseJSON v )
    <|> ( TonTransactions                      <$> parseJSON v )
    <|> ( TonWalletCard                        <$> parseJSON v )
    <|> ( TonWalletOwnershipProofChallenge     <$> parseJSON v )
    <|> ( TonWalletSecretPhrase                <$> parseJSON v )
    <|> ( TonWalletStakingInfo                 <$> parseJSON v )
    <|> ( TonWalletStakingTransaction          <$> parseJSON v )
    <|> ( TonWalletTransaction                 <$> parseJSON v )
    <|> ( TonWalletTransactions                <$> parseJSON v )
    <|> ( TonWalletTransferResult              <$> parseJSON v )
    <|> ( TrendingStickerSets                  <$> parseJSON v )
    <|> ( Update                               <$> parseJSON v )
    <|> ( Updates                              <$> parseJSON v )
    <|> ( UpgradeGiftResult                    <$> parseJSON v )
    <|> ( UpgradedGift                         <$> parseJSON v )
    <|> ( UpgradedGiftCollectionNames          <$> parseJSON v )
    <|> ( UpgradedGiftDepositInfo              <$> parseJSON v )
    <|> ( UpgradedGiftValueInfo                <$> parseJSON v )
    <|> ( User                                 <$> parseJSON v )
    <|> ( UserFullInfo                         <$> parseJSON v )
    <|> ( UserLink                             <$> parseJSON v )
    <|> ( UserPrivacySettingRules              <$> parseJSON v )
    <|> ( UserSupportInfo                      <$> parseJSON v )
    <|> ( UserTonWalletAddress                 <$> parseJSON v )
    <|> ( UserTonWalletAddresses               <$> parseJSON v )
    <|> ( Users                                <$> parseJSON v )
    <|> ( ValidatedOrderInfo                   <$> parseJSON v )
    <|> ( VideoMessageAdvertisements           <$> parseJSON v )
    <|> ( WalletBotBalance                     <$> parseJSON v )
    <|> ( WebAppInfo                           <$> parseJSON v )
    <|> ( WebAppUrl                            <$> parseJSON v )
    <|> ( WebBrowserType                       <$> parseJSON v )
    <|> ( WebPageInstantView                   <$> parseJSON v )
    <|> ( WidgetPublicData                     <$> parseJSON v )
    <|> ( WidgetQueryAnswer                    <$> parseJSON v )
