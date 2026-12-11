module TD.Query.SearchRecommendedNewsfeed
  (SearchRecommendedNewsfeed(..)
  , defaultSearchRecommendedNewsfeed
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Returns recommended messages from channels for the newsfeed that are relevant to a query. Can be used only if getOption("is_newsfeed_available"). If getOption("need_premium_for_newsfeed"), then the method can be used only by Telegram Premium users. Returns 'TD.Data.NewsfeedRecommendations.NewsfeedRecommendations'
data SearchRecommendedNewsfeed
  = SearchRecommendedNewsfeed
    { query :: Maybe T.Text -- ^ Query to search for; must be non-empty
    , limit :: Maybe Int    -- ^ The maximum number of messages to be returned; 1-200
    }
  deriving (Eq, Show)

instance I.ShortShow SearchRecommendedNewsfeed where
  shortShow
    SearchRecommendedNewsfeed
      { query = query_
      , limit = limit_
      }
        = "SearchRecommendedNewsfeed"
          ++ I.cc
          [ "query" `I.p` query_
          , "limit" `I.p` limit_
          ]

instance AT.ToJSON SearchRecommendedNewsfeed where
  toJSON
    SearchRecommendedNewsfeed
      { query = query_
      , limit = limit_
      }
        = A.object
          [ "@type" A..= AT.String "searchRecommendedNewsfeed"
          , "query" A..= query_
          , "limit" A..= limit_
          ]

defaultSearchRecommendedNewsfeed :: SearchRecommendedNewsfeed
defaultSearchRecommendedNewsfeed =
  SearchRecommendedNewsfeed
    { query = Nothing
    , limit = Nothing
    }

