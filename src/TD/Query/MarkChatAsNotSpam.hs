module TD.Query.MarkChatAsNotSpam
  (MarkChatAsNotSpam(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Removes the spam mark from a chat that was automatically marked as spam. The chat is moved to the main chat list and its notification settings are reset to the default. Returns 'TD.Data.Ok.Ok'
data MarkChatAsNotSpam
  = MarkChatAsNotSpam
    { chat_id :: Maybe Int -- ^ Chat identifier
    }
  deriving (Eq, Show)

instance I.ShortShow MarkChatAsNotSpam where
  shortShow
    MarkChatAsNotSpam
      { chat_id = chat_id_
      }
        = "MarkChatAsNotSpam"
          ++ I.cc
          [ "chat_id" `I.p` chat_id_
          ]

instance AT.ToJSON MarkChatAsNotSpam where
  toJSON
    MarkChatAsNotSpam
      { chat_id = chat_id_
      }
        = A.object
          [ "@type"   A..= AT.String "markChatAsNotSpam"
          , "chat_id" A..= chat_id_
          ]

