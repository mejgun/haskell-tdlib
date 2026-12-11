module TD.Query.ClickNewsfeedSponsoredMessage
  (ClickNewsfeedSponsoredMessage(..)
  , defaultClickNewsfeedSponsoredMessage
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Informs TDLib that the user opened the sponsored chat from a sponsored message in the newsfeed via the button, the name, the chat photo, a mention in the sponsored message text, or the media in the sponsored message. Returns 'TD.Data.Ok.Ok'
data ClickNewsfeedSponsoredMessage
  = ClickNewsfeedSponsoredMessage
    { message_id      :: Maybe Int  -- ^ Identifier of the sponsored message
    , is_media_click  :: Maybe Bool -- ^ Pass true if the media was clicked in the sponsored message
    , from_fullscreen :: Maybe Bool -- ^ Pass true if the user expanded the video from the sponsored message fullscreen before the click
    }
  deriving (Eq, Show)

instance I.ShortShow ClickNewsfeedSponsoredMessage where
  shortShow
    ClickNewsfeedSponsoredMessage
      { message_id      = message_id_
      , is_media_click  = is_media_click_
      , from_fullscreen = from_fullscreen_
      }
        = "ClickNewsfeedSponsoredMessage"
          ++ I.cc
          [ "message_id"      `I.p` message_id_
          , "is_media_click"  `I.p` is_media_click_
          , "from_fullscreen" `I.p` from_fullscreen_
          ]

instance AT.ToJSON ClickNewsfeedSponsoredMessage where
  toJSON
    ClickNewsfeedSponsoredMessage
      { message_id      = message_id_
      , is_media_click  = is_media_click_
      , from_fullscreen = from_fullscreen_
      }
        = A.object
          [ "@type"           A..= AT.String "clickNewsfeedSponsoredMessage"
          , "message_id"      A..= message_id_
          , "is_media_click"  A..= is_media_click_
          , "from_fullscreen" A..= from_fullscreen_
          ]

defaultClickNewsfeedSponsoredMessage :: ClickNewsfeedSponsoredMessage
defaultClickNewsfeedSponsoredMessage =
  ClickNewsfeedSponsoredMessage
    { message_id      = Nothing
    , is_media_click  = Nothing
    , from_fullscreen = Nothing
    }

