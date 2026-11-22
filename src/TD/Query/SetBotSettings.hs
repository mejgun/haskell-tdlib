module TD.Query.SetBotSettings
  (SetBotSettings(..)
  , defaultSetBotSettings
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.BotSetting as BotSetting

-- | Changes settings of a bot. Can be called only if userTypeBot.can_be_edited == true. Returns 'TD.Data.Ok.Ok'
data SetBotSettings
  = SetBotSettings
    { bot_user_id :: Maybe Int                     -- ^ Identifier of the target bot
    , settings    :: Maybe [BotSetting.BotSetting] -- ^ The new settings of the bot; settings that aren't specified remain unchanged
    }
  deriving (Eq, Show)

instance I.ShortShow SetBotSettings where
  shortShow
    SetBotSettings
      { bot_user_id = bot_user_id_
      , settings    = settings_
      }
        = "SetBotSettings"
          ++ I.cc
          [ "bot_user_id" `I.p` bot_user_id_
          , "settings"    `I.p` settings_
          ]

instance AT.ToJSON SetBotSettings where
  toJSON
    SetBotSettings
      { bot_user_id = bot_user_id_
      , settings    = settings_
      }
        = A.object
          [ "@type"       A..= AT.String "setBotSettings"
          , "bot_user_id" A..= bot_user_id_
          , "settings"    A..= settings_
          ]

defaultSetBotSettings :: SetBotSettings
defaultSetBotSettings =
  SetBotSettings
    { bot_user_id = Nothing
    , settings    = Nothing
    }

