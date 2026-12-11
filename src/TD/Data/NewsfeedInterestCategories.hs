module TD.Data.NewsfeedInterestCategories
  (NewsfeedInterestCategories(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.NewsfeedInterestCategory as NewsfeedInterestCategory

data NewsfeedInterestCategories
  = NewsfeedInterestCategories -- ^ Contains a list of interest categories
    { categories            :: Maybe [NewsfeedInterestCategory.NewsfeedInterestCategory] -- ^ List of available interest categories
    , selected_category_ids :: Maybe [Int]                                               -- ^ Identifiers of the interest categories chosen by the current user
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedInterestCategories where
  shortShow NewsfeedInterestCategories
    { categories            = categories_
    , selected_category_ids = selected_category_ids_
    }
      = "NewsfeedInterestCategories"
        ++ I.cc
        [ "categories"            `I.p` categories_
        , "selected_category_ids" `I.p` selected_category_ids_
        ]

instance AT.FromJSON NewsfeedInterestCategories where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedInterestCategories" -> parseNewsfeedInterestCategories v
      _                            -> mempty
    
    where
      parseNewsfeedInterestCategories :: A.Value -> AT.Parser NewsfeedInterestCategories
      parseNewsfeedInterestCategories = A.withObject "NewsfeedInterestCategories" $ \o -> do
        categories_            <- o A..:?  "categories"
        selected_category_ids_ <- o A..:?  "selected_category_ids"
        pure $ NewsfeedInterestCategories
          { categories            = categories_
          , selected_category_ids = selected_category_ids_
          }
  parseJSON _ = mempty

