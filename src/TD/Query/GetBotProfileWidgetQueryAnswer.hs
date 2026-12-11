module TD.Query.GetBotProfileWidgetQueryAnswer
  (GetBotProfileWidgetQueryAnswer(..)
  , defaultGetBotProfileWidgetQueryAnswer
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.WidgetQueryType as WidgetQueryType
import qualified Data.ByteString as BS

-- | Sends a profile widget query to a bot and returns an answer. Returns an error with code 502 if the bot fails to answer the query before the query timeout expires. Returns 'TD.Data.WidgetQueryAnswer.WidgetQueryAnswer'
data GetBotProfileWidgetQueryAnswer
  = GetBotProfileWidgetQueryAnswer
    { bot_user_id :: Maybe Int                             -- ^ Identifier of the bot
    , query_type  :: Maybe WidgetQueryType.WidgetQueryType -- ^ Type of the query
    , _data       :: Maybe BS.ByteString                   -- ^ Data of the query
    }
  deriving (Eq, Show)

instance I.ShortShow GetBotProfileWidgetQueryAnswer where
  shortShow
    GetBotProfileWidgetQueryAnswer
      { bot_user_id = bot_user_id_
      , query_type  = query_type_
      , _data       = _data_
      }
        = "GetBotProfileWidgetQueryAnswer"
          ++ I.cc
          [ "bot_user_id" `I.p` bot_user_id_
          , "query_type"  `I.p` query_type_
          , "_data"       `I.p` _data_
          ]

instance AT.ToJSON GetBotProfileWidgetQueryAnswer where
  toJSON
    GetBotProfileWidgetQueryAnswer
      { bot_user_id = bot_user_id_
      , query_type  = query_type_
      , _data       = _data_
      }
        = A.object
          [ "@type"       A..= AT.String "getBotProfileWidgetQueryAnswer"
          , "bot_user_id" A..= bot_user_id_
          , "query_type"  A..= query_type_
          , "data"        A..= fmap I.writeBytes  _data_
          ]

defaultGetBotProfileWidgetQueryAnswer :: GetBotProfileWidgetQueryAnswer
defaultGetBotProfileWidgetQueryAnswer =
  GetBotProfileWidgetQueryAnswer
    { bot_user_id = Nothing
    , query_type  = Nothing
    , _data       = Nothing
    }

