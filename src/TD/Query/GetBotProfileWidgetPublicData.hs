module TD.Query.GetBotProfileWidgetPublicData
  (GetBotProfileWidgetPublicData(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns the current public data of the profile widget of a bot. Must be called only if the widget is visible on the screen and asked to poll its public data. Returns 'TD.Data.WidgetPublicData.WidgetPublicData'
data GetBotProfileWidgetPublicData
  = GetBotProfileWidgetPublicData
    { bot_user_id :: Maybe Int -- ^ Identifier of the bot
    }
  deriving (Eq, Show)

instance I.ShortShow GetBotProfileWidgetPublicData where
  shortShow
    GetBotProfileWidgetPublicData
      { bot_user_id = bot_user_id_
      }
        = "GetBotProfileWidgetPublicData"
          ++ I.cc
          [ "bot_user_id" `I.p` bot_user_id_
          ]

instance AT.ToJSON GetBotProfileWidgetPublicData where
  toJSON
    GetBotProfileWidgetPublicData
      { bot_user_id = bot_user_id_
      }
        = A.object
          [ "@type"       A..= AT.String "getBotProfileWidgetPublicData"
          , "bot_user_id" A..= bot_user_id_
          ]

