module TD.Query.GetNewsfeedInterestCategories
  (GetNewsfeedInterestCategories(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns the list of interest categories, which are used to recommend messages for the newsfeed, and the categories chosen by the current user. Returns 'TD.Data.NewsfeedInterestCategories.NewsfeedInterestCategories'
data GetNewsfeedInterestCategories
  = GetNewsfeedInterestCategories
  deriving (Eq, Show)

instance I.ShortShow GetNewsfeedInterestCategories where
  shortShow
    GetNewsfeedInterestCategories
        = "GetNewsfeedInterestCategories"

instance AT.ToJSON GetNewsfeedInterestCategories where
  toJSON
    GetNewsfeedInterestCategories
        = A.object
          [ "@type" A..= AT.String "getNewsfeedInterestCategories"
          ]

