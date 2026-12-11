module TD.Query.EditBotProfileWidgetChatData
  (EditBotProfileWidgetChatData(..)
  , defaultEditBotProfileWidgetChatData
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Edits data of the profile widget of the bot that is specific to a user; for bots only. Returns 'TD.Data.Ok.Ok'
data EditBotProfileWidgetChatData
  = EditBotProfileWidgetChatData
    { user_id   :: Maybe Int    -- ^ Identifier of the user
    , chat_data :: Maybe T.Text -- ^ New data of the widget that is specific to the user
    }
  deriving (Eq, Show)

instance I.ShortShow EditBotProfileWidgetChatData where
  shortShow
    EditBotProfileWidgetChatData
      { user_id   = user_id_
      , chat_data = chat_data_
      }
        = "EditBotProfileWidgetChatData"
          ++ I.cc
          [ "user_id"   `I.p` user_id_
          , "chat_data" `I.p` chat_data_
          ]

instance AT.ToJSON EditBotProfileWidgetChatData where
  toJSON
    EditBotProfileWidgetChatData
      { user_id   = user_id_
      , chat_data = chat_data_
      }
        = A.object
          [ "@type"     A..= AT.String "editBotProfileWidgetChatData"
          , "user_id"   A..= user_id_
          , "chat_data" A..= chat_data_
          ]

defaultEditBotProfileWidgetChatData :: EditBotProfileWidgetChatData
defaultEditBotProfileWidgetChatData =
  EditBotProfileWidgetChatData
    { user_id   = Nothing
    , chat_data = Nothing
    }

