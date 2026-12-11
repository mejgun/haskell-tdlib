module TD.Query.SetNewsfeedInterestCategories
  (SetNewsfeedInterestCategories(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Changes the list of interest categories chosen by the current user, which are used to recommend messages for the newsfeed. Returns 'TD.Data.Ok.Ok'
data SetNewsfeedInterestCategories
  = SetNewsfeedInterestCategories
    { category_ids :: Maybe [Int] -- ^ Identifiers of the chosen interest categories; replaces the previously chosen categories
    }
  deriving (Eq, Show)

instance I.ShortShow SetNewsfeedInterestCategories where
  shortShow
    SetNewsfeedInterestCategories
      { category_ids = category_ids_
      }
        = "SetNewsfeedInterestCategories"
          ++ I.cc
          [ "category_ids" `I.p` category_ids_
          ]

instance AT.ToJSON SetNewsfeedInterestCategories where
  toJSON
    SetNewsfeedInterestCategories
      { category_ids = category_ids_
      }
        = A.object
          [ "@type"        A..= AT.String "setNewsfeedInterestCategories"
          , "category_ids" A..= category_ids_
          ]

