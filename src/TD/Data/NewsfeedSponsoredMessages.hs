module TD.Data.NewsfeedSponsoredMessages
  (NewsfeedSponsoredMessages(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.SponsoredMessage as SponsoredMessage

data NewsfeedSponsoredMessages
  = NewsfeedSponsoredMessages -- ^ Contains a list of sponsored messages to be shown in the newsfeed
    { messages              :: Maybe [SponsoredMessage.SponsoredMessage] -- ^ List of sponsored messages
    , messages_before_first :: Maybe Int                                 -- ^ The minimum number of messages from the newsfeed to be shown before the first sponsored message
    , messages_between      :: Maybe Int                                 -- ^ The minimum number of messages from the newsfeed to be shown between sponsored messages. Sponsored messages must be shown at least two screens apart
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedSponsoredMessages where
  shortShow NewsfeedSponsoredMessages
    { messages              = messages_
    , messages_before_first = messages_before_first_
    , messages_between      = messages_between_
    }
      = "NewsfeedSponsoredMessages"
        ++ I.cc
        [ "messages"              `I.p` messages_
        , "messages_before_first" `I.p` messages_before_first_
        , "messages_between"      `I.p` messages_between_
        ]

instance AT.FromJSON NewsfeedSponsoredMessages where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedSponsoredMessages" -> parseNewsfeedSponsoredMessages v
      _                           -> mempty
    
    where
      parseNewsfeedSponsoredMessages :: A.Value -> AT.Parser NewsfeedSponsoredMessages
      parseNewsfeedSponsoredMessages = A.withObject "NewsfeedSponsoredMessages" $ \o -> do
        messages_              <- o A..:?  "messages"
        messages_before_first_ <- o A..:?  "messages_before_first"
        messages_between_      <- o A..:?  "messages_between"
        pure $ NewsfeedSponsoredMessages
          { messages              = messages_
          , messages_before_first = messages_before_first_
          , messages_between      = messages_between_
          }
  parseJSON _ = mempty

