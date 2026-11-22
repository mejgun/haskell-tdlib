module TD.Data.ThemeSettings
  (ThemeSettings(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.BuiltInTheme as BuiltInTheme
import qualified TD.Data.Background as Background
import qualified TD.Data.BackgroundFill as BackgroundFill

data ThemeSettings
  = ThemeSettings -- ^ Describes theme settings
    { base_theme                        :: Maybe BuiltInTheme.BuiltInTheme     -- ^ Base theme for this theme
    , accent_color                      :: Maybe Int                           -- ^ Theme accent color in ARGB format
    , background                        :: Maybe Background.Background         -- ^ The background to be used in chats; may be null
    , outgoing_message_fill             :: Maybe BackgroundFill.BackgroundFill -- ^ The fill to be used as a background for outgoing messages; may be null if the fill from the base theme must be used instead
    , animate_outgoing_message_fill     :: Maybe Bool                          -- ^ If true, the freeform gradient fill needs to be animated on every sent message
    , has_outgoing_message_accent_color :: Maybe Bool                          -- ^ True, if there is a chosen accent color for outgoing messages; otherwise, the color must be deduced from other theme settings
    , outgoing_message_accent_color     :: Maybe Int                           -- ^ Accent color of outgoing messages in ARGB format; must be ignored if has_outgoing_message_accent_color is false
    }
  deriving (Eq, Show)

instance I.ShortShow ThemeSettings where
  shortShow ThemeSettings
    { base_theme                        = base_theme_
    , accent_color                      = accent_color_
    , background                        = background_
    , outgoing_message_fill             = outgoing_message_fill_
    , animate_outgoing_message_fill     = animate_outgoing_message_fill_
    , has_outgoing_message_accent_color = has_outgoing_message_accent_color_
    , outgoing_message_accent_color     = outgoing_message_accent_color_
    }
      = "ThemeSettings"
        ++ I.cc
        [ "base_theme"                        `I.p` base_theme_
        , "accent_color"                      `I.p` accent_color_
        , "background"                        `I.p` background_
        , "outgoing_message_fill"             `I.p` outgoing_message_fill_
        , "animate_outgoing_message_fill"     `I.p` animate_outgoing_message_fill_
        , "has_outgoing_message_accent_color" `I.p` has_outgoing_message_accent_color_
        , "outgoing_message_accent_color"     `I.p` outgoing_message_accent_color_
        ]

instance AT.FromJSON ThemeSettings where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "themeSettings" -> parseThemeSettings v
      _               -> mempty
    
    where
      parseThemeSettings :: A.Value -> AT.Parser ThemeSettings
      parseThemeSettings = A.withObject "ThemeSettings" $ \o -> do
        base_theme_                        <- o A..:?  "base_theme"
        accent_color_                      <- o A..:?  "accent_color"
        background_                        <- o A..:?  "background"
        outgoing_message_fill_             <- o A..:?  "outgoing_message_fill"
        animate_outgoing_message_fill_     <- o A..:?  "animate_outgoing_message_fill"
        has_outgoing_message_accent_color_ <- o A..:?  "has_outgoing_message_accent_color"
        outgoing_message_accent_color_     <- o A..:?  "outgoing_message_accent_color"
        pure $ ThemeSettings
          { base_theme                        = base_theme_
          , accent_color                      = accent_color_
          , background                        = background_
          , outgoing_message_fill             = outgoing_message_fill_
          , animate_outgoing_message_fill     = animate_outgoing_message_fill_
          , has_outgoing_message_accent_color = has_outgoing_message_accent_color_
          , outgoing_message_accent_color     = outgoing_message_accent_color_
          }
  parseJSON _ = mempty

