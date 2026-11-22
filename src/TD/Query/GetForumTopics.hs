module TD.Query.GetForumTopics
  (GetForumTopics(..)
  , defaultGetForumTopics
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns found forum topics in a forum supergroup chat or a chat with a bot with topics. This is a temporary method for getting information about the topic list from the server. Returns 'TD.Data.ForumTopics.ForumTopics'
data GetForumTopics
  = GetForumTopics
    { chat_id               :: Maybe Int    -- ^ Identifier of the chat
    , query                 :: Maybe T.Text -- ^ Query to search for in the forum topic's name
    , icon_custom_emoji_id  :: Maybe Int    -- ^ If non-zero, then only topics with the icon with the given custom emoji identifier will be returned; must be 0 in chats with bots
    , exclude_open          :: Maybe Bool   -- ^ Pass true to exclude open topics; must be false in chats with bots
    , exclude_closed        :: Maybe Bool   -- ^ Pass true to exclude closed topics; must be false in chats with bots
    , offset_date           :: Maybe Int    -- ^ The date starting from which the results need to be fetched. Use 0 or any date in the future to get results from the last topic
    , offset_message_id     :: Maybe Int    -- ^ The message identifier of the last message in the last found topic, or 0 for the first request
    , offset_forum_topic_id :: Maybe Int    -- ^ The forum topic identifier of the last found topic, or 0 for the first request
    , limit                 :: Maybe Int    -- ^ The maximum number of forum topics to be returned; up to 100. For optimal performance, the number of returned forum topics is chosen by TDLib and can be smaller than the specified limit
    }
  deriving (Eq, Show)

instance I.ShortShow GetForumTopics where
  shortShow
    GetForumTopics
      { chat_id               = chat_id_
      , query                 = query_
      , icon_custom_emoji_id  = icon_custom_emoji_id_
      , exclude_open          = exclude_open_
      , exclude_closed        = exclude_closed_
      , offset_date           = offset_date_
      , offset_message_id     = offset_message_id_
      , offset_forum_topic_id = offset_forum_topic_id_
      , limit                 = limit_
      }
        = "GetForumTopics"
          ++ I.cc
          [ "chat_id"               `I.p` chat_id_
          , "query"                 `I.p` query_
          , "icon_custom_emoji_id"  `I.p` icon_custom_emoji_id_
          , "exclude_open"          `I.p` exclude_open_
          , "exclude_closed"        `I.p` exclude_closed_
          , "offset_date"           `I.p` offset_date_
          , "offset_message_id"     `I.p` offset_message_id_
          , "offset_forum_topic_id" `I.p` offset_forum_topic_id_
          , "limit"                 `I.p` limit_
          ]

instance AT.ToJSON GetForumTopics where
  toJSON
    GetForumTopics
      { chat_id               = chat_id_
      , query                 = query_
      , icon_custom_emoji_id  = icon_custom_emoji_id_
      , exclude_open          = exclude_open_
      , exclude_closed        = exclude_closed_
      , offset_date           = offset_date_
      , offset_message_id     = offset_message_id_
      , offset_forum_topic_id = offset_forum_topic_id_
      , limit                 = limit_
      }
        = A.object
          [ "@type"                 A..= AT.String "getForumTopics"
          , "chat_id"               A..= chat_id_
          , "query"                 A..= query_
          , "icon_custom_emoji_id"  A..= fmap I.writeInt64  icon_custom_emoji_id_
          , "exclude_open"          A..= exclude_open_
          , "exclude_closed"        A..= exclude_closed_
          , "offset_date"           A..= offset_date_
          , "offset_message_id"     A..= offset_message_id_
          , "offset_forum_topic_id" A..= offset_forum_topic_id_
          , "limit"                 A..= limit_
          ]

defaultGetForumTopics :: GetForumTopics
defaultGetForumTopics =
  GetForumTopics
    { chat_id               = Nothing
    , query                 = Nothing
    , icon_custom_emoji_id  = Nothing
    , exclude_open          = Nothing
    , exclude_closed        = Nothing
    , offset_date           = Nothing
    , offset_message_id     = Nothing
    , offset_forum_topic_id = Nothing
    , limit                 = Nothing
    }

