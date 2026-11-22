module TD.Data.SuggestedAction
  (SuggestedAction(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T
import qualified TD.Data.FormattedText as FormattedText

-- | Describes an action suggested to the current user
data SuggestedAction
  = SuggestedActionEnableArchiveAndMuteNewChats -- ^ Suggests that the user enable the archive_and_mute_new_chats_from_unknown_users setting in archiveChatListSettings
  | SuggestedActionCheckPassword -- ^ Suggests that the user check whether they still remember their 2-step verification password
  | SuggestedActionCheckPhoneNumber -- ^ Suggests that the user check whether the authorization phone number is correct and change the phone number if it is inaccessible
  | SuggestedActionViewChecksHint -- ^ Suggests that the user view a hint about the meaning of one and two check marks on sent messages
  | SuggestedActionViewFirstTonWalletTransferHint -- ^ Suggests that the user view a hint about receiving the first TON wallet transfer
  | SuggestedActionConvertToBroadcastGroup -- ^ Suggests that the user convert the specified supergroup to a broadcast group
    { supergroup_id :: Maybe Int -- ^ Supergroup identifier
    }
  | SuggestedActionSetPassword -- ^ Suggests that the user set a 2-step verification password to be able to log in again
    { authorization_delay :: Maybe Int -- ^ The number of days to pass between consecutive authorizations if the user declines to set a password; if 0, then the user is advised to set the password for security reasons
    }
  | SuggestedActionUpgradePremium -- ^ Suggests that the user upgrade the Premium subscription from monthly payments to annual payments
  | SuggestedActionRestorePremium -- ^ Suggests that the user restore a recently expired Premium subscription
  | SuggestedActionSubscribeToAnnualPremium -- ^ Suggests that the user subscribe to the Premium subscription with annual payments
  | SuggestedActionGiftPremiumForChristmas -- ^ Suggests that the user gift Telegram Premium to friends for Christmas
  | SuggestedActionSetBirthdate -- ^ Suggests that the user set their birthdate
  | SuggestedActionSetProfilePhoto -- ^ Suggests that the user set a profile photo
  | SuggestedActionExtendPremium -- ^ Suggests that the user extend their expiring Telegram Premium subscription
    { manage_premium_subscription_url :: Maybe T.Text -- ^ A URL for managing the Telegram Premium subscription
    }
  | SuggestedActionExtendStarSubscriptions -- ^ Suggests that the user extend their expiring Telegram Star subscriptions. Call getStarSubscriptions with only_expiring == true to get the number of expiring subscriptions and the number of Telegram Stars that must be bought
  | SuggestedActionCustom -- ^ A custom suggestion to be shown at the top of the chat list
    { name        :: Maybe T.Text                      -- ^ Unique name of the suggestion
    , title       :: Maybe FormattedText.FormattedText -- ^ Title of the suggestion
    , description :: Maybe FormattedText.FormattedText -- ^ Description of the suggestion
    , url         :: Maybe T.Text                      -- ^ The link to open when the suggestion is clicked
    }
  | SuggestedActionSetLoginEmailAddress -- ^ Suggests that the user add a login email address. Call isLoginEmailAddressRequired, and then setLoginEmailAddress or checkLoginEmailAddressCode to change the login email address
    { can_be_hidden :: Maybe Bool -- ^ True, if the suggested action can be hidden using hideSuggestedAction. Otherwise, the user must not be able to use the application without setting up the email address
    }
  | SuggestedActionAddLoginPasskey -- ^ Suggests that the user add a passkey for login using addLoginPasskey
  deriving (Eq, Show)

instance I.ShortShow SuggestedAction where
  shortShow SuggestedActionEnableArchiveAndMuteNewChats
      = "SuggestedActionEnableArchiveAndMuteNewChats"
  shortShow SuggestedActionCheckPassword
      = "SuggestedActionCheckPassword"
  shortShow SuggestedActionCheckPhoneNumber
      = "SuggestedActionCheckPhoneNumber"
  shortShow SuggestedActionViewChecksHint
      = "SuggestedActionViewChecksHint"
  shortShow SuggestedActionViewFirstTonWalletTransferHint
      = "SuggestedActionViewFirstTonWalletTransferHint"
  shortShow SuggestedActionConvertToBroadcastGroup
    { supergroup_id = supergroup_id_
    }
      = "SuggestedActionConvertToBroadcastGroup"
        ++ I.cc
        [ "supergroup_id" `I.p` supergroup_id_
        ]
  shortShow SuggestedActionSetPassword
    { authorization_delay = authorization_delay_
    }
      = "SuggestedActionSetPassword"
        ++ I.cc
        [ "authorization_delay" `I.p` authorization_delay_
        ]
  shortShow SuggestedActionUpgradePremium
      = "SuggestedActionUpgradePremium"
  shortShow SuggestedActionRestorePremium
      = "SuggestedActionRestorePremium"
  shortShow SuggestedActionSubscribeToAnnualPremium
      = "SuggestedActionSubscribeToAnnualPremium"
  shortShow SuggestedActionGiftPremiumForChristmas
      = "SuggestedActionGiftPremiumForChristmas"
  shortShow SuggestedActionSetBirthdate
      = "SuggestedActionSetBirthdate"
  shortShow SuggestedActionSetProfilePhoto
      = "SuggestedActionSetProfilePhoto"
  shortShow SuggestedActionExtendPremium
    { manage_premium_subscription_url = manage_premium_subscription_url_
    }
      = "SuggestedActionExtendPremium"
        ++ I.cc
        [ "manage_premium_subscription_url" `I.p` manage_premium_subscription_url_
        ]
  shortShow SuggestedActionExtendStarSubscriptions
      = "SuggestedActionExtendStarSubscriptions"
  shortShow SuggestedActionCustom
    { name        = name_
    , title       = title_
    , description = description_
    , url         = url_
    }
      = "SuggestedActionCustom"
        ++ I.cc
        [ "name"        `I.p` name_
        , "title"       `I.p` title_
        , "description" `I.p` description_
        , "url"         `I.p` url_
        ]
  shortShow SuggestedActionSetLoginEmailAddress
    { can_be_hidden = can_be_hidden_
    }
      = "SuggestedActionSetLoginEmailAddress"
        ++ I.cc
        [ "can_be_hidden" `I.p` can_be_hidden_
        ]
  shortShow SuggestedActionAddLoginPasskey
      = "SuggestedActionAddLoginPasskey"

instance AT.FromJSON SuggestedAction where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "suggestedActionEnableArchiveAndMuteNewChats"   -> pure SuggestedActionEnableArchiveAndMuteNewChats
      "suggestedActionCheckPassword"                  -> pure SuggestedActionCheckPassword
      "suggestedActionCheckPhoneNumber"               -> pure SuggestedActionCheckPhoneNumber
      "suggestedActionViewChecksHint"                 -> pure SuggestedActionViewChecksHint
      "suggestedActionViewFirstTonWalletTransferHint" -> pure SuggestedActionViewFirstTonWalletTransferHint
      "suggestedActionConvertToBroadcastGroup"        -> parseSuggestedActionConvertToBroadcastGroup v
      "suggestedActionSetPassword"                    -> parseSuggestedActionSetPassword v
      "suggestedActionUpgradePremium"                 -> pure SuggestedActionUpgradePremium
      "suggestedActionRestorePremium"                 -> pure SuggestedActionRestorePremium
      "suggestedActionSubscribeToAnnualPremium"       -> pure SuggestedActionSubscribeToAnnualPremium
      "suggestedActionGiftPremiumForChristmas"        -> pure SuggestedActionGiftPremiumForChristmas
      "suggestedActionSetBirthdate"                   -> pure SuggestedActionSetBirthdate
      "suggestedActionSetProfilePhoto"                -> pure SuggestedActionSetProfilePhoto
      "suggestedActionExtendPremium"                  -> parseSuggestedActionExtendPremium v
      "suggestedActionExtendStarSubscriptions"        -> pure SuggestedActionExtendStarSubscriptions
      "suggestedActionCustom"                         -> parseSuggestedActionCustom v
      "suggestedActionSetLoginEmailAddress"           -> parseSuggestedActionSetLoginEmailAddress v
      "suggestedActionAddLoginPasskey"                -> pure SuggestedActionAddLoginPasskey
      _                                               -> mempty
    
    where
      parseSuggestedActionConvertToBroadcastGroup :: A.Value -> AT.Parser SuggestedAction
      parseSuggestedActionConvertToBroadcastGroup = A.withObject "SuggestedActionConvertToBroadcastGroup" $ \o -> do
        supergroup_id_ <- o A..:?  "supergroup_id"
        pure $ SuggestedActionConvertToBroadcastGroup
          { supergroup_id = supergroup_id_
          }
      parseSuggestedActionSetPassword :: A.Value -> AT.Parser SuggestedAction
      parseSuggestedActionSetPassword = A.withObject "SuggestedActionSetPassword" $ \o -> do
        authorization_delay_ <- o A..:?  "authorization_delay"
        pure $ SuggestedActionSetPassword
          { authorization_delay = authorization_delay_
          }
      parseSuggestedActionExtendPremium :: A.Value -> AT.Parser SuggestedAction
      parseSuggestedActionExtendPremium = A.withObject "SuggestedActionExtendPremium" $ \o -> do
        manage_premium_subscription_url_ <- o A..:?  "manage_premium_subscription_url"
        pure $ SuggestedActionExtendPremium
          { manage_premium_subscription_url = manage_premium_subscription_url_
          }
      parseSuggestedActionCustom :: A.Value -> AT.Parser SuggestedAction
      parseSuggestedActionCustom = A.withObject "SuggestedActionCustom" $ \o -> do
        name_        <- o A..:?  "name"
        title_       <- o A..:?  "title"
        description_ <- o A..:?  "description"
        url_         <- o A..:?  "url"
        pure $ SuggestedActionCustom
          { name        = name_
          , title       = title_
          , description = description_
          , url         = url_
          }
      parseSuggestedActionSetLoginEmailAddress :: A.Value -> AT.Parser SuggestedAction
      parseSuggestedActionSetLoginEmailAddress = A.withObject "SuggestedActionSetLoginEmailAddress" $ \o -> do
        can_be_hidden_ <- o A..:?  "can_be_hidden"
        pure $ SuggestedActionSetLoginEmailAddress
          { can_be_hidden = can_be_hidden_
          }
  parseJSON _ = mempty

instance AT.ToJSON SuggestedAction where
  toJSON SuggestedActionEnableArchiveAndMuteNewChats
      = A.object
        [ "@type" A..= AT.String "suggestedActionEnableArchiveAndMuteNewChats"
        ]
  toJSON SuggestedActionCheckPassword
      = A.object
        [ "@type" A..= AT.String "suggestedActionCheckPassword"
        ]
  toJSON SuggestedActionCheckPhoneNumber
      = A.object
        [ "@type" A..= AT.String "suggestedActionCheckPhoneNumber"
        ]
  toJSON SuggestedActionViewChecksHint
      = A.object
        [ "@type" A..= AT.String "suggestedActionViewChecksHint"
        ]
  toJSON SuggestedActionViewFirstTonWalletTransferHint
      = A.object
        [ "@type" A..= AT.String "suggestedActionViewFirstTonWalletTransferHint"
        ]
  toJSON SuggestedActionConvertToBroadcastGroup
    { supergroup_id = supergroup_id_
    }
      = A.object
        [ "@type"         A..= AT.String "suggestedActionConvertToBroadcastGroup"
        , "supergroup_id" A..= supergroup_id_
        ]
  toJSON SuggestedActionSetPassword
    { authorization_delay = authorization_delay_
    }
      = A.object
        [ "@type"               A..= AT.String "suggestedActionSetPassword"
        , "authorization_delay" A..= authorization_delay_
        ]
  toJSON SuggestedActionUpgradePremium
      = A.object
        [ "@type" A..= AT.String "suggestedActionUpgradePremium"
        ]
  toJSON SuggestedActionRestorePremium
      = A.object
        [ "@type" A..= AT.String "suggestedActionRestorePremium"
        ]
  toJSON SuggestedActionSubscribeToAnnualPremium
      = A.object
        [ "@type" A..= AT.String "suggestedActionSubscribeToAnnualPremium"
        ]
  toJSON SuggestedActionGiftPremiumForChristmas
      = A.object
        [ "@type" A..= AT.String "suggestedActionGiftPremiumForChristmas"
        ]
  toJSON SuggestedActionSetBirthdate
      = A.object
        [ "@type" A..= AT.String "suggestedActionSetBirthdate"
        ]
  toJSON SuggestedActionSetProfilePhoto
      = A.object
        [ "@type" A..= AT.String "suggestedActionSetProfilePhoto"
        ]
  toJSON SuggestedActionExtendPremium
    { manage_premium_subscription_url = manage_premium_subscription_url_
    }
      = A.object
        [ "@type"                           A..= AT.String "suggestedActionExtendPremium"
        , "manage_premium_subscription_url" A..= manage_premium_subscription_url_
        ]
  toJSON SuggestedActionExtendStarSubscriptions
      = A.object
        [ "@type" A..= AT.String "suggestedActionExtendStarSubscriptions"
        ]
  toJSON SuggestedActionCustom
    { name        = name_
    , title       = title_
    , description = description_
    , url         = url_
    }
      = A.object
        [ "@type"       A..= AT.String "suggestedActionCustom"
        , "name"        A..= name_
        , "title"       A..= title_
        , "description" A..= description_
        , "url"         A..= url_
        ]
  toJSON SuggestedActionSetLoginEmailAddress
    { can_be_hidden = can_be_hidden_
    }
      = A.object
        [ "@type"         A..= AT.String "suggestedActionSetLoginEmailAddress"
        , "can_be_hidden" A..= can_be_hidden_
        ]
  toJSON SuggestedActionAddLoginPasskey
      = A.object
        [ "@type" A..= AT.String "suggestedActionAddLoginPasskey"
        ]

