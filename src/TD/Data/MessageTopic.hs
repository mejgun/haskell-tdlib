module TD.Data.MessageTopic
  (MessageTopic(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Describes a topic of messages in a chat
data MessageTopic
  = MessageTopicThread -- ^ A topic in a non-forum supergroup chat
    { message_thread_id :: Maybe Int -- ^ Unique identifier of the message thread
    }
  | MessageTopicForum -- ^ A topic in a forum supergroup chat or a chat with a bot
    { forum_topic_id :: Maybe Int -- ^ Unique identifier of the forum topic
    }
  | MessageTopicDirectMessages -- ^ A topic in a channel direct messages chat administered by the current user
    { direct_messages_chat_topic_id :: Maybe Int -- ^ Unique identifier of the topic
    }
  | MessageTopicSavedMessages -- ^ A topic in the Saved Messages chat
    { saved_messages_topic_id :: Maybe Int -- ^ Unique identifier of the Saved Messages topic
    }
  deriving (Eq, Show)

instance I.ShortShow MessageTopic where
  shortShow MessageTopicThread
    { message_thread_id = message_thread_id_
    }
      = "MessageTopicThread"
        ++ I.cc
        [ "message_thread_id" `I.p` message_thread_id_
        ]
  shortShow MessageTopicForum
    { forum_topic_id = forum_topic_id_
    }
      = "MessageTopicForum"
        ++ I.cc
        [ "forum_topic_id" `I.p` forum_topic_id_
        ]
  shortShow MessageTopicDirectMessages
    { direct_messages_chat_topic_id = direct_messages_chat_topic_id_
    }
      = "MessageTopicDirectMessages"
        ++ I.cc
        [ "direct_messages_chat_topic_id" `I.p` direct_messages_chat_topic_id_
        ]
  shortShow MessageTopicSavedMessages
    { saved_messages_topic_id = saved_messages_topic_id_
    }
      = "MessageTopicSavedMessages"
        ++ I.cc
        [ "saved_messages_topic_id" `I.p` saved_messages_topic_id_
        ]

instance AT.FromJSON MessageTopic where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "messageTopicThread"         -> parseMessageTopicThread v
      "messageTopicForum"          -> parseMessageTopicForum v
      "messageTopicDirectMessages" -> parseMessageTopicDirectMessages v
      "messageTopicSavedMessages"  -> parseMessageTopicSavedMessages v
      _                            -> mempty
    
    where
      parseMessageTopicThread :: A.Value -> AT.Parser MessageTopic
      parseMessageTopicThread = A.withObject "MessageTopicThread" $ \o -> do
        message_thread_id_ <- o A..:?  "message_thread_id"
        pure $ MessageTopicThread
          { message_thread_id = message_thread_id_
          }
      parseMessageTopicForum :: A.Value -> AT.Parser MessageTopic
      parseMessageTopicForum = A.withObject "MessageTopicForum" $ \o -> do
        forum_topic_id_ <- o A..:?  "forum_topic_id"
        pure $ MessageTopicForum
          { forum_topic_id = forum_topic_id_
          }
      parseMessageTopicDirectMessages :: A.Value -> AT.Parser MessageTopic
      parseMessageTopicDirectMessages = A.withObject "MessageTopicDirectMessages" $ \o -> do
        direct_messages_chat_topic_id_ <- o A..:?  "direct_messages_chat_topic_id"
        pure $ MessageTopicDirectMessages
          { direct_messages_chat_topic_id = direct_messages_chat_topic_id_
          }
      parseMessageTopicSavedMessages :: A.Value -> AT.Parser MessageTopic
      parseMessageTopicSavedMessages = A.withObject "MessageTopicSavedMessages" $ \o -> do
        saved_messages_topic_id_ <- o A..:?  "saved_messages_topic_id"
        pure $ MessageTopicSavedMessages
          { saved_messages_topic_id = saved_messages_topic_id_
          }
  parseJSON _ = mempty

instance AT.ToJSON MessageTopic where
  toJSON MessageTopicThread
    { message_thread_id = message_thread_id_
    }
      = A.object
        [ "@type"             A..= AT.String "messageTopicThread"
        , "message_thread_id" A..= message_thread_id_
        ]
  toJSON MessageTopicForum
    { forum_topic_id = forum_topic_id_
    }
      = A.object
        [ "@type"          A..= AT.String "messageTopicForum"
        , "forum_topic_id" A..= forum_topic_id_
        ]
  toJSON MessageTopicDirectMessages
    { direct_messages_chat_topic_id = direct_messages_chat_topic_id_
    }
      = A.object
        [ "@type"                         A..= AT.String "messageTopicDirectMessages"
        , "direct_messages_chat_topic_id" A..= direct_messages_chat_topic_id_
        ]
  toJSON MessageTopicSavedMessages
    { saved_messages_topic_id = saved_messages_topic_id_
    }
      = A.object
        [ "@type"                   A..= AT.String "messageTopicSavedMessages"
        , "saved_messages_topic_id" A..= saved_messages_topic_id_
        ]

