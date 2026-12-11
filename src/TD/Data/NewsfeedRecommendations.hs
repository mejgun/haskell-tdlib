module TD.Data.NewsfeedRecommendations
  (NewsfeedRecommendations(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.NewsfeedItem as NewsfeedItem

data NewsfeedRecommendations
  = NewsfeedRecommendations -- ^ Contains a list of recommended messages from the newsfeed
    { recommendation_id :: Maybe Int                         -- ^ Unique identifier of the list of recommendations
    , items             :: Maybe [NewsfeedItem.NewsfeedItem] -- ^ The list of recommended items
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedRecommendations where
  shortShow NewsfeedRecommendations
    { recommendation_id = recommendation_id_
    , items             = items_
    }
      = "NewsfeedRecommendations"
        ++ I.cc
        [ "recommendation_id" `I.p` recommendation_id_
        , "items"             `I.p` items_
        ]

instance AT.FromJSON NewsfeedRecommendations where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedRecommendations" -> parseNewsfeedRecommendations v
      _                         -> mempty
    
    where
      parseNewsfeedRecommendations :: A.Value -> AT.Parser NewsfeedRecommendations
      parseNewsfeedRecommendations = A.withObject "NewsfeedRecommendations" $ \o -> do
        recommendation_id_ <- fmap I.readInt64 <$> o A..:?  "recommendation_id"
        items_             <- o A..:?                       "items"
        pure $ NewsfeedRecommendations
          { recommendation_id = recommendation_id_
          , items             = items_
          }
  parseJSON _ = mempty

