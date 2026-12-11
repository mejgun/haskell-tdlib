module TD.Data.NewsfeedItem
  (NewsfeedItem(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.Message as Message

-- | Describes an item in the list of recommended messages from the newsfeed
data NewsfeedItem
  = NewsfeedItemMessage -- ^ A message
    { message             :: Maybe Message.Message -- ^ The message
    , recommendation_rank :: Maybe Int             -- ^ 1-based rank of the message in the list of recommended messages
    }
  | NewsfeedItemMessageAlbum -- ^ An album of messages
    { messages                  :: Maybe [Message.Message] -- ^ The messages in the album in the order of increasing message identifiers
    , first_recommendation_rank :: Maybe Int               -- ^ 1-based rank of the first message of the album in the list of recommended messages; the other messages of the album have consecutive ranks
    }
  | NewsfeedItemInterestCategories -- ^ A block for choosing interest categories of the user. Use getNewsfeedInterestCategories to get the list of available interest categories
  deriving (Eq, Show)

instance I.ShortShow NewsfeedItem where
  shortShow NewsfeedItemMessage
    { message             = message_
    , recommendation_rank = recommendation_rank_
    }
      = "NewsfeedItemMessage"
        ++ I.cc
        [ "message"             `I.p` message_
        , "recommendation_rank" `I.p` recommendation_rank_
        ]
  shortShow NewsfeedItemMessageAlbum
    { messages                  = messages_
    , first_recommendation_rank = first_recommendation_rank_
    }
      = "NewsfeedItemMessageAlbum"
        ++ I.cc
        [ "messages"                  `I.p` messages_
        , "first_recommendation_rank" `I.p` first_recommendation_rank_
        ]
  shortShow NewsfeedItemInterestCategories
      = "NewsfeedItemInterestCategories"

instance AT.FromJSON NewsfeedItem where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedItemMessage"            -> parseNewsfeedItemMessage v
      "newsfeedItemMessageAlbum"       -> parseNewsfeedItemMessageAlbum v
      "newsfeedItemInterestCategories" -> pure NewsfeedItemInterestCategories
      _                                -> mempty
    
    where
      parseNewsfeedItemMessage :: A.Value -> AT.Parser NewsfeedItem
      parseNewsfeedItemMessage = A.withObject "NewsfeedItemMessage" $ \o -> do
        message_             <- o A..:?  "message"
        recommendation_rank_ <- o A..:?  "recommendation_rank"
        pure $ NewsfeedItemMessage
          { message             = message_
          , recommendation_rank = recommendation_rank_
          }
      parseNewsfeedItemMessageAlbum :: A.Value -> AT.Parser NewsfeedItem
      parseNewsfeedItemMessageAlbum = A.withObject "NewsfeedItemMessageAlbum" $ \o -> do
        messages_                  <- o A..:?  "messages"
        first_recommendation_rank_ <- o A..:?  "first_recommendation_rank"
        pure $ NewsfeedItemMessageAlbum
          { messages                  = messages_
          , first_recommendation_rank = first_recommendation_rank_
          }
  parseJSON _ = mempty

