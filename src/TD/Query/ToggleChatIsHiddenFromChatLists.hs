module TD.Query.ToggleChatIsHiddenFromChatLists
  (ToggleChatIsHiddenFromChatLists(..)
  , defaultToggleChatIsHiddenFromChatLists
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Changes whether a channel chat is hidden from chat lists, so that its messages are shown only in the newsfeed. Can be used to join a channel to show it only in the newsfeed. Can be used only if getOption("is_newsfeed_available"). If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users. Returns 'TD.Data.ChatJoinResult.ChatJoinResult'
data ToggleChatIsHiddenFromChatLists
  = ToggleChatIsHiddenFromChatLists
    { chat_id                   :: Maybe Int  -- ^ Chat identifier of the channel
    , is_hidden_from_chat_lists :: Maybe Bool -- ^ Pass true to hide the channel from chat lists; pass false to show it in chat lists
    }
  deriving (Eq, Show)

instance I.ShortShow ToggleChatIsHiddenFromChatLists where
  shortShow
    ToggleChatIsHiddenFromChatLists
      { chat_id                   = chat_id_
      , is_hidden_from_chat_lists = is_hidden_from_chat_lists_
      }
        = "ToggleChatIsHiddenFromChatLists"
          ++ I.cc
          [ "chat_id"                   `I.p` chat_id_
          , "is_hidden_from_chat_lists" `I.p` is_hidden_from_chat_lists_
          ]

instance AT.ToJSON ToggleChatIsHiddenFromChatLists where
  toJSON
    ToggleChatIsHiddenFromChatLists
      { chat_id                   = chat_id_
      , is_hidden_from_chat_lists = is_hidden_from_chat_lists_
      }
        = A.object
          [ "@type"                     A..= AT.String "toggleChatIsHiddenFromChatLists"
          , "chat_id"                   A..= chat_id_
          , "is_hidden_from_chat_lists" A..= is_hidden_from_chat_lists_
          ]

defaultToggleChatIsHiddenFromChatLists :: ToggleChatIsHiddenFromChatLists
defaultToggleChatIsHiddenFromChatLists =
  ToggleChatIsHiddenFromChatLists
    { chat_id                   = Nothing
    , is_hidden_from_chat_lists = Nothing
    }

