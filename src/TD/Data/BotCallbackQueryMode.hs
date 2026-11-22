module TD.Data.BotCallbackQueryMode
  (BotCallbackQueryMode(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Describes how callback queries are received by a bot
data BotCallbackQueryMode
  = BotCallbackQueryModeDefault -- ^ Callback queries are always received in updateNewCallbackQuery; the message with the button can be inaccessible to the bot
  | BotCallbackQueryModeAuto -- ^ Callback queries are received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery if the message with the button is inaccessible to the bot. Rarely, the message can still be inaccessible to the bot in updateNewCallbackQuery
  | BotCallbackQueryModeInline -- ^ Callback queries are always received in updateNewInlineCallbackQuery instead of updateNewCallbackQuery
  deriving (Eq, Show)

instance I.ShortShow BotCallbackQueryMode where
  shortShow BotCallbackQueryModeDefault
      = "BotCallbackQueryModeDefault"
  shortShow BotCallbackQueryModeAuto
      = "BotCallbackQueryModeAuto"
  shortShow BotCallbackQueryModeInline
      = "BotCallbackQueryModeInline"

instance AT.FromJSON BotCallbackQueryMode where
  parseJSON (AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "botCallbackQueryModeDefault" -> pure BotCallbackQueryModeDefault
      "botCallbackQueryModeAuto"    -> pure BotCallbackQueryModeAuto
      "botCallbackQueryModeInline"  -> pure BotCallbackQueryModeInline
      _                             -> mempty
    
  parseJSON _ = mempty

instance AT.ToJSON BotCallbackQueryMode where
  toJSON BotCallbackQueryModeDefault
      = A.object
        [ "@type" A..= AT.String "botCallbackQueryModeDefault"
        ]
  toJSON BotCallbackQueryModeAuto
      = A.object
        [ "@type" A..= AT.String "botCallbackQueryModeAuto"
        ]
  toJSON BotCallbackQueryModeInline
      = A.object
        [ "@type" A..= AT.String "botCallbackQueryModeInline"
        ]

