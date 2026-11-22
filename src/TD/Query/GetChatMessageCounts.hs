module TD.Query.GetChatMessageCounts
  (GetChatMessageCounts(..)
  , defaultGetChatMessageCounts
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.MessageTopic as MessageTopic
import qualified TD.Data.SearchMessagesFilter as SearchMessagesFilter

-- | Returns approximate numbers of messages of the specified types in the chat or its topic. Returns 'TD.Data.ChatMessageCounts.ChatMessageCounts'
data GetChatMessageCounts
  = GetChatMessageCounts
    { chat_id      :: Maybe Int                                         -- ^ Identifier of the chat in which to count messages
    , topic_id     :: Maybe MessageTopic.MessageTopic                   -- ^ Pass a topic identifier to get the numbers of messages only in a specific topic; pass null to get the numbers of messages in all topics; message threads aren't supported
    , filters      :: Maybe [SearchMessagesFilter.SearchMessagesFilter] -- ^ Filters for message content; searchMessagesFilterEmpty is unsupported in this function
    , return_local :: Maybe Bool                                        -- ^ Pass true to get the numbers of messages without sending network requests; -1 is returned for the numbers of messages, which are unknown locally
    }
  deriving (Eq, Show)

instance I.ShortShow GetChatMessageCounts where
  shortShow
    GetChatMessageCounts
      { chat_id      = chat_id_
      , topic_id     = topic_id_
      , filters      = filters_
      , return_local = return_local_
      }
        = "GetChatMessageCounts"
          ++ I.cc
          [ "chat_id"      `I.p` chat_id_
          , "topic_id"     `I.p` topic_id_
          , "filters"      `I.p` filters_
          , "return_local" `I.p` return_local_
          ]

instance AT.ToJSON GetChatMessageCounts where
  toJSON
    GetChatMessageCounts
      { chat_id      = chat_id_
      , topic_id     = topic_id_
      , filters      = filters_
      , return_local = return_local_
      }
        = A.object
          [ "@type"        A..= AT.String "getChatMessageCounts"
          , "chat_id"      A..= chat_id_
          , "topic_id"     A..= topic_id_
          , "filters"      A..= filters_
          , "return_local" A..= return_local_
          ]

defaultGetChatMessageCounts :: GetChatMessageCounts
defaultGetChatMessageCounts =
  GetChatMessageCounts
    { chat_id      = Nothing
    , topic_id     = Nothing
    , filters      = Nothing
    , return_local = Nothing
    }

