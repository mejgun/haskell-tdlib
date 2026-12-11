module TD.Query.SetNewsfeedMessageInterest
  (SetNewsfeedMessageInterest(..)
  , defaultSetNewsfeedMessageInterest
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Informs the server whether a recommended message from the newsfeed is interesting to the current user. The information is used to improve recommendations. Returns 'TD.Data.Ok.Ok'
data SetNewsfeedMessageInterest
  = SetNewsfeedMessageInterest
    { chat_id        :: Maybe Int  -- ^ Identifier of the channel chat that sent the message
    , message_id     :: Maybe Int  -- ^ Identifier of the message
    , is_interesting :: Maybe Bool -- ^ Pass true if the message is interesting to the user; pass false if the message isn't interesting to the user
    }
  deriving (Eq, Show)

instance I.ShortShow SetNewsfeedMessageInterest where
  shortShow
    SetNewsfeedMessageInterest
      { chat_id        = chat_id_
      , message_id     = message_id_
      , is_interesting = is_interesting_
      }
        = "SetNewsfeedMessageInterest"
          ++ I.cc
          [ "chat_id"        `I.p` chat_id_
          , "message_id"     `I.p` message_id_
          , "is_interesting" `I.p` is_interesting_
          ]

instance AT.ToJSON SetNewsfeedMessageInterest where
  toJSON
    SetNewsfeedMessageInterest
      { chat_id        = chat_id_
      , message_id     = message_id_
      , is_interesting = is_interesting_
      }
        = A.object
          [ "@type"          A..= AT.String "setNewsfeedMessageInterest"
          , "chat_id"        A..= chat_id_
          , "message_id"     A..= message_id_
          , "is_interesting" A..= is_interesting_
          ]

defaultSetNewsfeedMessageInterest :: SetNewsfeedMessageInterest
defaultSetNewsfeedMessageInterest =
  SetNewsfeedMessageInterest
    { chat_id        = Nothing
    , message_id     = Nothing
    , is_interesting = Nothing
    }

