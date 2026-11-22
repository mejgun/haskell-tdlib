module TD.Data.ChatMessageCounts
  (ChatMessageCounts(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

data ChatMessageCounts
  = ChatMessageCounts -- ^ Contains approximate numbers of messages in a chat
    { counts :: Maybe [Int] -- ^ Approximate number of messages for each of the requested filters in the same order; -1 for the numbers of messages, which are unknown locally, if only local data was requested
    }
  deriving (Eq, Show)

instance I.ShortShow ChatMessageCounts where
  shortShow ChatMessageCounts
    { counts = counts_
    }
      = "ChatMessageCounts"
        ++ I.cc
        [ "counts" `I.p` counts_
        ]

instance AT.FromJSON ChatMessageCounts where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "chatMessageCounts" -> parseChatMessageCounts v
      _                   -> mempty
    
    where
      parseChatMessageCounts :: A.Value -> AT.Parser ChatMessageCounts
      parseChatMessageCounts = A.withObject "ChatMessageCounts" $ \o -> do
        counts_ <- o A..:?  "counts"
        pure $ ChatMessageCounts
          { counts = counts_
          }
  parseJSON _ = mempty

