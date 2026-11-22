module TD.Data.InputMessageReplyTo
  (InputMessageReplyTo(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.InputTextQuote as InputTextQuote
import qualified Data.Text as T

-- | Contains information about the message or the story to be replied to
data InputMessageReplyTo
  = InputMessageReplyToMessage -- ^ Describes a message to be replied to in the same chat and forum topic
    { message_id        :: Maybe Int                           -- ^ The identifier of the message to be replied to in the same chat and forum topic. A message can be replied to in the same chat and forum topic only if messageProperties.can_be_replied
    , quote             :: Maybe InputTextQuote.InputTextQuote -- ^ Quote from the message to be replied to; pass null if none. Must always be null for replies in secret chats
    , checklist_task_id :: Maybe Int                           -- ^ Identifier of the checklist task in the message to be replied to; pass 0 to reply to the whole message
    , poll_option_id    :: Maybe T.Text                        -- ^ Identifier of the poll option in the message to be replied to; pass an empty string if none
    }
  | InputMessageReplyToExternalMessage -- ^ Describes a message to be replied to that is from a different chat or a forum topic; not supported in secret chats
    { chat_id           :: Maybe Int                           -- ^ The identifier of the chat to which the message to be replied to belongs
    , message_id        :: Maybe Int                           -- ^ The identifier of the message to be replied to in the specified chat. A message can be replied to in another chat or forum topic only if messageProperties.can_be_replied_in_another_chat
    , quote             :: Maybe InputTextQuote.InputTextQuote -- ^ Quote from the message to be replied to; pass null if none
    , checklist_task_id :: Maybe Int                           -- ^ Identifier of the checklist task in the message to be replied to; pass 0 to reply to the whole message
    , poll_option_id    :: Maybe T.Text                        -- ^ Identifier of the poll option in the message to be replied to; pass an empty string if none
    }
  | InputMessageReplyToStory -- ^ Describes a story to be replied to
    { story_poster_chat_id :: Maybe Int -- ^ The identifier of the poster of the story. Currently, stories can be replied to only in the chat that posted the story; channel stories can't be replied to
    , story_id             :: Maybe Int -- ^ The identifier of the story
    }
  | InputMessageReplyToEphemeralMessage -- ^ Describes an ephemeral message to be replied to; for bots only
    { ephemeral_message_id :: Maybe Int -- ^ The identifier of the ephemeral message to be replied to
    }
  deriving (Eq, Show)

instance I.ShortShow InputMessageReplyTo where
  shortShow InputMessageReplyToMessage
    { message_id        = message_id_
    , quote             = quote_
    , checklist_task_id = checklist_task_id_
    , poll_option_id    = poll_option_id_
    }
      = "InputMessageReplyToMessage"
        ++ I.cc
        [ "message_id"        `I.p` message_id_
        , "quote"             `I.p` quote_
        , "checklist_task_id" `I.p` checklist_task_id_
        , "poll_option_id"    `I.p` poll_option_id_
        ]
  shortShow InputMessageReplyToExternalMessage
    { chat_id           = chat_id_
    , message_id        = message_id_
    , quote             = quote_
    , checklist_task_id = checklist_task_id_
    , poll_option_id    = poll_option_id_
    }
      = "InputMessageReplyToExternalMessage"
        ++ I.cc
        [ "chat_id"           `I.p` chat_id_
        , "message_id"        `I.p` message_id_
        , "quote"             `I.p` quote_
        , "checklist_task_id" `I.p` checklist_task_id_
        , "poll_option_id"    `I.p` poll_option_id_
        ]
  shortShow InputMessageReplyToStory
    { story_poster_chat_id = story_poster_chat_id_
    , story_id             = story_id_
    }
      = "InputMessageReplyToStory"
        ++ I.cc
        [ "story_poster_chat_id" `I.p` story_poster_chat_id_
        , "story_id"             `I.p` story_id_
        ]
  shortShow InputMessageReplyToEphemeralMessage
    { ephemeral_message_id = ephemeral_message_id_
    }
      = "InputMessageReplyToEphemeralMessage"
        ++ I.cc
        [ "ephemeral_message_id" `I.p` ephemeral_message_id_
        ]

instance AT.FromJSON InputMessageReplyTo where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "inputMessageReplyToMessage"          -> parseInputMessageReplyToMessage v
      "inputMessageReplyToExternalMessage"  -> parseInputMessageReplyToExternalMessage v
      "inputMessageReplyToStory"            -> parseInputMessageReplyToStory v
      "inputMessageReplyToEphemeralMessage" -> parseInputMessageReplyToEphemeralMessage v
      _                                     -> mempty
    
    where
      parseInputMessageReplyToMessage :: A.Value -> AT.Parser InputMessageReplyTo
      parseInputMessageReplyToMessage = A.withObject "InputMessageReplyToMessage" $ \o -> do
        message_id_        <- o A..:?  "message_id"
        quote_             <- o A..:?  "quote"
        checklist_task_id_ <- o A..:?  "checklist_task_id"
        poll_option_id_    <- o A..:?  "poll_option_id"
        pure $ InputMessageReplyToMessage
          { message_id        = message_id_
          , quote             = quote_
          , checklist_task_id = checklist_task_id_
          , poll_option_id    = poll_option_id_
          }
      parseInputMessageReplyToExternalMessage :: A.Value -> AT.Parser InputMessageReplyTo
      parseInputMessageReplyToExternalMessage = A.withObject "InputMessageReplyToExternalMessage" $ \o -> do
        chat_id_           <- o A..:?  "chat_id"
        message_id_        <- o A..:?  "message_id"
        quote_             <- o A..:?  "quote"
        checklist_task_id_ <- o A..:?  "checklist_task_id"
        poll_option_id_    <- o A..:?  "poll_option_id"
        pure $ InputMessageReplyToExternalMessage
          { chat_id           = chat_id_
          , message_id        = message_id_
          , quote             = quote_
          , checklist_task_id = checklist_task_id_
          , poll_option_id    = poll_option_id_
          }
      parseInputMessageReplyToStory :: A.Value -> AT.Parser InputMessageReplyTo
      parseInputMessageReplyToStory = A.withObject "InputMessageReplyToStory" $ \o -> do
        story_poster_chat_id_ <- o A..:?  "story_poster_chat_id"
        story_id_             <- o A..:?  "story_id"
        pure $ InputMessageReplyToStory
          { story_poster_chat_id = story_poster_chat_id_
          , story_id             = story_id_
          }
      parseInputMessageReplyToEphemeralMessage :: A.Value -> AT.Parser InputMessageReplyTo
      parseInputMessageReplyToEphemeralMessage = A.withObject "InputMessageReplyToEphemeralMessage" $ \o -> do
        ephemeral_message_id_ <- o A..:?  "ephemeral_message_id"
        pure $ InputMessageReplyToEphemeralMessage
          { ephemeral_message_id = ephemeral_message_id_
          }
  parseJSON _ = mempty

instance AT.ToJSON InputMessageReplyTo where
  toJSON InputMessageReplyToMessage
    { message_id        = message_id_
    , quote             = quote_
    , checklist_task_id = checklist_task_id_
    , poll_option_id    = poll_option_id_
    }
      = A.object
        [ "@type"             A..= AT.String "inputMessageReplyToMessage"
        , "message_id"        A..= message_id_
        , "quote"             A..= quote_
        , "checklist_task_id" A..= checklist_task_id_
        , "poll_option_id"    A..= poll_option_id_
        ]
  toJSON InputMessageReplyToExternalMessage
    { chat_id           = chat_id_
    , message_id        = message_id_
    , quote             = quote_
    , checklist_task_id = checklist_task_id_
    , poll_option_id    = poll_option_id_
    }
      = A.object
        [ "@type"             A..= AT.String "inputMessageReplyToExternalMessage"
        , "chat_id"           A..= chat_id_
        , "message_id"        A..= message_id_
        , "quote"             A..= quote_
        , "checklist_task_id" A..= checklist_task_id_
        , "poll_option_id"    A..= poll_option_id_
        ]
  toJSON InputMessageReplyToStory
    { story_poster_chat_id = story_poster_chat_id_
    , story_id             = story_id_
    }
      = A.object
        [ "@type"                A..= AT.String "inputMessageReplyToStory"
        , "story_poster_chat_id" A..= story_poster_chat_id_
        , "story_id"             A..= story_id_
        ]
  toJSON InputMessageReplyToEphemeralMessage
    { ephemeral_message_id = ephemeral_message_id_
    }
      = A.object
        [ "@type"                A..= AT.String "inputMessageReplyToEphemeralMessage"
        , "ephemeral_message_id" A..= ephemeral_message_id_
        ]

