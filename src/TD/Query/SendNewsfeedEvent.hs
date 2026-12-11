module TD.Query.SendNewsfeedEvent
  (SendNewsfeedEvent(..)
  , defaultSendNewsfeedEvent
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.NewsfeedAction as NewsfeedAction
import qualified TD.Data.MessageSource as MessageSource
import qualified TD.Data.NewsfeedRecommendation as NewsfeedRecommendation

-- | Informs TDLib about an action with a message or a chat from the newsfeed that can't be observed by the server. Returns 'TD.Data.Ok.Ok'
data SendNewsfeedEvent
  = SendNewsfeedEvent
    { chat_id        :: Maybe Int                                           -- ^ Identifier of the channel chat
    , message_id     :: Maybe Int                                           -- ^ Identifier of the message; pass 0 for newsfeedActionHideChat and newsfeedActionOpenChat if the action isn't related to a message
    , action         :: Maybe NewsfeedAction.NewsfeedAction                 -- ^ The action
    , duration_ms    :: Maybe Int                                           -- ^ Duration of the action, in milliseconds; for example, the time before returning to the app after a link was opened or the duration of media viewing; 0 if unknown
    , source         :: Maybe MessageSource.MessageSource                   -- ^ Source of the action; pass null if unknown
    , recommendation :: Maybe NewsfeedRecommendation.NewsfeedRecommendation -- ^ The newsfeed recommendation that led to the action; pass null if the action isn't related to a recommendation
    }
  deriving (Eq, Show)

instance I.ShortShow SendNewsfeedEvent where
  shortShow
    SendNewsfeedEvent
      { chat_id        = chat_id_
      , message_id     = message_id_
      , action         = action_
      , duration_ms    = duration_ms_
      , source         = source_
      , recommendation = recommendation_
      }
        = "SendNewsfeedEvent"
          ++ I.cc
          [ "chat_id"        `I.p` chat_id_
          , "message_id"     `I.p` message_id_
          , "action"         `I.p` action_
          , "duration_ms"    `I.p` duration_ms_
          , "source"         `I.p` source_
          , "recommendation" `I.p` recommendation_
          ]

instance AT.ToJSON SendNewsfeedEvent where
  toJSON
    SendNewsfeedEvent
      { chat_id        = chat_id_
      , message_id     = message_id_
      , action         = action_
      , duration_ms    = duration_ms_
      , source         = source_
      , recommendation = recommendation_
      }
        = A.object
          [ "@type"          A..= AT.String "sendNewsfeedEvent"
          , "chat_id"        A..= chat_id_
          , "message_id"     A..= message_id_
          , "action"         A..= action_
          , "duration_ms"    A..= duration_ms_
          , "source"         A..= source_
          , "recommendation" A..= recommendation_
          ]

defaultSendNewsfeedEvent :: SendNewsfeedEvent
defaultSendNewsfeedEvent =
  SendNewsfeedEvent
    { chat_id        = Nothing
    , message_id     = Nothing
    , action         = Nothing
    , duration_ms    = Nothing
    , source         = Nothing
    , recommendation = Nothing
    }

