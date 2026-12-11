module TD.Query.GetNewsfeedSponsoredMessages
  (GetNewsfeedSponsoredMessages(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns sponsored messages to be shown in the newsfeed. If all received sponsored messages were shown, then the method must be called again to receive more sponsored messages. If no sponsored messages were received, then the method must not be called again until the newsfeed is reopened. If no sponsored message was shown before the end of the newsfeed, then the first one must be shown after the last message. Returns 'TD.Data.NewsfeedSponsoredMessages.NewsfeedSponsoredMessages'
data GetNewsfeedSponsoredMessages
  = GetNewsfeedSponsoredMessages
    { for_recommendations :: Maybe Bool -- ^ Pass true to get sponsored messages for the newsfeed returned by getRecommendedNewsfeed; pass false to get them for the newsfeed returned by getNewsfeed
    }
  deriving (Eq, Show)

instance I.ShortShow GetNewsfeedSponsoredMessages where
  shortShow
    GetNewsfeedSponsoredMessages
      { for_recommendations = for_recommendations_
      }
        = "GetNewsfeedSponsoredMessages"
          ++ I.cc
          [ "for_recommendations" `I.p` for_recommendations_
          ]

instance AT.ToJSON GetNewsfeedSponsoredMessages where
  toJSON
    GetNewsfeedSponsoredMessages
      { for_recommendations = for_recommendations_
      }
        = A.object
          [ "@type"               A..= AT.String "getNewsfeedSponsoredMessages"
          , "for_recommendations" A..= for_recommendations_
          ]

