module TD.Query.GetNewsfeed
  (GetNewsfeed(..)
  , defaultGetNewsfeed
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.NewsfeedPosition as NewsfeedPosition

-- | Returns messages from the newsfeed in reverse chronological order. The newsfeed contains messages from all channels joined by the current user, including the channels hidden from chat lists, or only from the channels in a chat folder. Can be used only if getOption("is_newsfeed_available"). If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users. Returns 'TD.Data.Messages.Messages'
data GetNewsfeed
  = GetNewsfeed
    { chat_folder_id     :: Maybe Int                               -- ^ Identifier of the chat folder from whose channels messages must be returned; pass 0 to get messages from all joined channels
    , from_position      :: Maybe NewsfeedPosition.NewsfeedPosition -- ^ Position of the message starting from which messages must be returned; pass null to get results from the newest message. Ignored if from_read_position is true
    , from_read_position :: Maybe Bool                              -- ^ Pass true to get results starting from the position of the last read message
    , offset             :: Maybe Int                               -- ^ Specify 0 to get results from exactly the specified position or a negative number from -99 to -1 to get additionally -offset newer messages
    , limit              :: Maybe Int                               -- ^ The maximum number of messages to be returned; must be positive and can't be greater than 100. If the offset is negative, then the limit must be greater than or equal to -offset. For optimal performance, the number of returned messages is chosen by the server and can be smaller than the specified limit
    }
  deriving (Eq, Show)

instance I.ShortShow GetNewsfeed where
  shortShow
    GetNewsfeed
      { chat_folder_id     = chat_folder_id_
      , from_position      = from_position_
      , from_read_position = from_read_position_
      , offset             = offset_
      , limit              = limit_
      }
        = "GetNewsfeed"
          ++ I.cc
          [ "chat_folder_id"     `I.p` chat_folder_id_
          , "from_position"      `I.p` from_position_
          , "from_read_position" `I.p` from_read_position_
          , "offset"             `I.p` offset_
          , "limit"              `I.p` limit_
          ]

instance AT.ToJSON GetNewsfeed where
  toJSON
    GetNewsfeed
      { chat_folder_id     = chat_folder_id_
      , from_position      = from_position_
      , from_read_position = from_read_position_
      , offset             = offset_
      , limit              = limit_
      }
        = A.object
          [ "@type"              A..= AT.String "getNewsfeed"
          , "chat_folder_id"     A..= chat_folder_id_
          , "from_position"      A..= from_position_
          , "from_read_position" A..= from_read_position_
          , "offset"             A..= offset_
          , "limit"              A..= limit_
          ]

defaultGetNewsfeed :: GetNewsfeed
defaultGetNewsfeed =
  GetNewsfeed
    { chat_folder_id     = Nothing
    , from_position      = Nothing
    , from_read_position = Nothing
    , offset             = Nothing
    , limit              = Nothing
    }

