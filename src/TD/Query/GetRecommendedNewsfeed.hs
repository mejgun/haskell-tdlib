module TD.Query.GetRecommendedNewsfeed
  (GetRecommendedNewsfeed(..)
  , defaultGetRecommendedNewsfeed
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns recommended messages from channels for the newsfeed. Can be used only if getOption("is_newsfeed_available"). If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users. Returns 'TD.Data.NewsfeedRecommendations.NewsfeedRecommendations'
data GetRecommendedNewsfeed
  = GetRecommendedNewsfeed
    { limit   :: Maybe Int  -- ^ The maximum number of messages to be returned; 1-200
    , refresh :: Maybe Bool -- ^ Pass true if the user explicitly requested to refresh the recommendations
    }
  deriving (Eq, Show)

instance I.ShortShow GetRecommendedNewsfeed where
  shortShow
    GetRecommendedNewsfeed
      { limit   = limit_
      , refresh = refresh_
      }
        = "GetRecommendedNewsfeed"
          ++ I.cc
          [ "limit"   `I.p` limit_
          , "refresh" `I.p` refresh_
          ]

instance AT.ToJSON GetRecommendedNewsfeed where
  toJSON
    GetRecommendedNewsfeed
      { limit   = limit_
      , refresh = refresh_
      }
        = A.object
          [ "@type"   A..= AT.String "getRecommendedNewsfeed"
          , "limit"   A..= limit_
          , "refresh" A..= refresh_
          ]

defaultGetRecommendedNewsfeed :: GetRecommendedNewsfeed
defaultGetRecommendedNewsfeed =
  GetRecommendedNewsfeed
    { limit   = Nothing
    , refresh = Nothing
    }

