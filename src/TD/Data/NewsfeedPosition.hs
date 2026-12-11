module TD.Data.NewsfeedPosition
  ( NewsfeedPosition(..)    
  , defaultNewsfeedPosition 
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

data NewsfeedPosition
  = NewsfeedPosition -- ^ Describes a position in the newsfeed
    { date       :: Maybe Int -- ^ Point in time (Unix timestamp) when the message was sent
    , chat_id    :: Maybe Int -- ^ Identifier of the channel chat that sent the message
    , message_id :: Maybe Int -- ^ Identifier of the message
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedPosition where
  shortShow NewsfeedPosition
    { date       = date_
    , chat_id    = chat_id_
    , message_id = message_id_
    }
      = "NewsfeedPosition"
        ++ I.cc
        [ "date"       `I.p` date_
        , "chat_id"    `I.p` chat_id_
        , "message_id" `I.p` message_id_
        ]

instance AT.FromJSON NewsfeedPosition where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedPosition" -> parseNewsfeedPosition v
      _                  -> mempty
    
    where
      parseNewsfeedPosition :: A.Value -> AT.Parser NewsfeedPosition
      parseNewsfeedPosition = A.withObject "NewsfeedPosition" $ \o -> do
        date_       <- o A..:?  "date"
        chat_id_    <- o A..:?  "chat_id"
        message_id_ <- o A..:?  "message_id"
        pure $ NewsfeedPosition
          { date       = date_
          , chat_id    = chat_id_
          , message_id = message_id_
          }
  parseJSON _ = mempty

instance AT.ToJSON NewsfeedPosition where
  toJSON NewsfeedPosition
    { date       = date_
    , chat_id    = chat_id_
    , message_id = message_id_
    }
      = A.object
        [ "@type"      A..= AT.String "newsfeedPosition"
        , "date"       A..= date_
        , "chat_id"    A..= chat_id_
        , "message_id" A..= message_id_
        ]

defaultNewsfeedPosition :: NewsfeedPosition
defaultNewsfeedPosition =
  NewsfeedPosition
    { date       = Nothing
    , chat_id    = Nothing
    , message_id = Nothing
    }

