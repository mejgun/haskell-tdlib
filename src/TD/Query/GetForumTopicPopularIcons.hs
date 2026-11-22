module TD.Query.GetForumTopicPopularIcons
  (GetForumTopicPopularIcons(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns the list of custom emoji that are most often used as icons of recent topics in a forum supergroup chat. Returns 'TD.Data.Stickers.Stickers'
data GetForumTopicPopularIcons
  = GetForumTopicPopularIcons
    { chat_id :: Maybe Int -- ^ Identifier of the chat
    }
  deriving (Eq, Show)

instance I.ShortShow GetForumTopicPopularIcons where
  shortShow
    GetForumTopicPopularIcons
      { chat_id = chat_id_
      }
        = "GetForumTopicPopularIcons"
          ++ I.cc
          [ "chat_id" `I.p` chat_id_
          ]

instance AT.ToJSON GetForumTopicPopularIcons where
  toJSON
    GetForumTopicPopularIcons
      { chat_id = chat_id_
      }
        = A.object
          [ "@type"   A..= AT.String "getForumTopicPopularIcons"
          , "chat_id" A..= chat_id_
          ]

