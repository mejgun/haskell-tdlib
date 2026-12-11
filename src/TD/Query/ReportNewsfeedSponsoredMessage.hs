module TD.Query.ReportNewsfeedSponsoredMessage
  (ReportNewsfeedSponsoredMessage(..)
  , defaultReportNewsfeedSponsoredMessage
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.ByteString as BS

-- | Reports a sponsored message from the newsfeed to Telegram moderators. Returns 'TD.Data.ReportSponsoredResult.ReportSponsoredResult'
data ReportNewsfeedSponsoredMessage
  = ReportNewsfeedSponsoredMessage
    { message_id :: Maybe Int           -- ^ Identifier of the sponsored message
    , option_id  :: Maybe BS.ByteString -- ^ Option identifier chosen by the user; leave empty for the initial request
    }
  deriving (Eq, Show)

instance I.ShortShow ReportNewsfeedSponsoredMessage where
  shortShow
    ReportNewsfeedSponsoredMessage
      { message_id = message_id_
      , option_id  = option_id_
      }
        = "ReportNewsfeedSponsoredMessage"
          ++ I.cc
          [ "message_id" `I.p` message_id_
          , "option_id"  `I.p` option_id_
          ]

instance AT.ToJSON ReportNewsfeedSponsoredMessage where
  toJSON
    ReportNewsfeedSponsoredMessage
      { message_id = message_id_
      , option_id  = option_id_
      }
        = A.object
          [ "@type"      A..= AT.String "reportNewsfeedSponsoredMessage"
          , "message_id" A..= message_id_
          , "option_id"  A..= fmap I.writeBytes  option_id_
          ]

defaultReportNewsfeedSponsoredMessage :: ReportNewsfeedSponsoredMessage
defaultReportNewsfeedSponsoredMessage =
  ReportNewsfeedSponsoredMessage
    { message_id = Nothing
    , option_id  = Nothing
    }

