module TD.Data.NewsfeedInterestCategory
  (NewsfeedInterestCategory(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

data NewsfeedInterestCategory
  = NewsfeedInterestCategory -- ^ Describes an interest category used to recommend messages for the newsfeed
    { _id             :: Maybe Int    -- ^ Unique identifier of the category
    , title           :: Maybe T.Text -- ^ Title of the category
    , emoji           :: Maybe T.Text -- ^ Emoji corresponding to the category; may be empty
    , custom_emoji_id :: Maybe Int    -- ^ Identifier of the custom emoji corresponding to the category; 0 if none
    }
  deriving (Eq, Show)

instance I.ShortShow NewsfeedInterestCategory where
  shortShow NewsfeedInterestCategory
    { _id             = _id_
    , title           = title_
    , emoji           = emoji_
    , custom_emoji_id = custom_emoji_id_
    }
      = "NewsfeedInterestCategory"
        ++ I.cc
        [ "_id"             `I.p` _id_
        , "title"           `I.p` title_
        , "emoji"           `I.p` emoji_
        , "custom_emoji_id" `I.p` custom_emoji_id_
        ]

instance AT.FromJSON NewsfeedInterestCategory where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedInterestCategory" -> parseNewsfeedInterestCategory v
      _                          -> mempty
    
    where
      parseNewsfeedInterestCategory :: A.Value -> AT.Parser NewsfeedInterestCategory
      parseNewsfeedInterestCategory = A.withObject "NewsfeedInterestCategory" $ \o -> do
        _id_             <- o A..:?                       "id"
        title_           <- o A..:?                       "title"
        emoji_           <- o A..:?                       "emoji"
        custom_emoji_id_ <- fmap I.readInt64 <$> o A..:?  "custom_emoji_id"
        pure $ NewsfeedInterestCategory
          { _id             = _id_
          , title           = title_
          , emoji           = emoji_
          , custom_emoji_id = custom_emoji_id_
          }
  parseJSON _ = mempty

