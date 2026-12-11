module TD.Query.ViewNewsfeedSponsoredMessage
  (ViewNewsfeedSponsoredMessage(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Informs TDLib that the user viewed a sponsored message from the newsfeed. Returns 'TD.Data.Ok.Ok'
data ViewNewsfeedSponsoredMessage
  = ViewNewsfeedSponsoredMessage
    { message_id :: Maybe Int -- ^ Identifier of the sponsored message
    }
  deriving (Eq, Show)

instance I.ShortShow ViewNewsfeedSponsoredMessage where
  shortShow
    ViewNewsfeedSponsoredMessage
      { message_id = message_id_
      }
        = "ViewNewsfeedSponsoredMessage"
          ++ I.cc
          [ "message_id" `I.p` message_id_
          ]

instance AT.ToJSON ViewNewsfeedSponsoredMessage where
  toJSON
    ViewNewsfeedSponsoredMessage
      { message_id = message_id_
      }
        = A.object
          [ "@type"      A..= AT.String "viewNewsfeedSponsoredMessage"
          , "message_id" A..= message_id_
          ]

