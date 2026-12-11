module TD.Data.NewsfeedRecommendation
  ( NewsfeedRecommendation(..)    
  , defaultNewsfeedRecommendation 
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

data NewsfeedRecommendation
  = NewsfeedRecommendation -- ^ Describes a message recommendation from the newsfeed
    { recommendation_id :: Maybe Int -- ^ Identifier of the list of recommendations
    , rank              :: Maybe Int -- ^ Rank of the recommended message in the list of recommendations
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedRecommendation where
  shortShow NewsfeedRecommendation
    { recommendation_id = recommendation_id_
    , rank              = rank_
    }
      = "NewsfeedRecommendation"
        ++ I.cc
        [ "recommendation_id" `I.p` recommendation_id_
        , "rank"              `I.p` rank_
        ]

instance AT.FromJSON NewsfeedRecommendation where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedRecommendation" -> parseNewsfeedRecommendation v
      _                        -> mempty
    
    where
      parseNewsfeedRecommendation :: A.Value -> AT.Parser NewsfeedRecommendation
      parseNewsfeedRecommendation = A.withObject "NewsfeedRecommendation" $ \o -> do
        recommendation_id_ <- fmap I.readInt64 <$> o A..:?  "recommendation_id"
        rank_              <- o A..:?                       "rank"
        pure $ NewsfeedRecommendation
          { recommendation_id = recommendation_id_
          , rank              = rank_
          }
  parseJSON _ = mempty

instance AT.ToJSON NewsfeedRecommendation where
  toJSON NewsfeedRecommendation
    { recommendation_id = recommendation_id_
    , rank              = rank_
    }
      = A.object
        [ "@type"             A..= AT.String "newsfeedRecommendation"
        , "recommendation_id" A..= fmap I.writeInt64  recommendation_id_
        , "rank"              A..= rank_
        ]

defaultNewsfeedRecommendation :: NewsfeedRecommendation
defaultNewsfeedRecommendation =
  NewsfeedRecommendation
    { recommendation_id = Nothing
    , rank              = Nothing
    }

