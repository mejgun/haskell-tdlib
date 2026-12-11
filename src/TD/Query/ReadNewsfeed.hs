module TD.Query.ReadNewsfeed
  (ReadNewsfeed(..)
  , defaultReadNewsfeed
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.NewsfeedPosition as NewsfeedPosition

-- | Marks messages in the newsfeed as read up to the specified position. Returns 'TD.Data.Ok.Ok'
data ReadNewsfeed
  = ReadNewsfeed
    { chat_folder_id :: Maybe Int                               -- ^ Identifier of the chat folder whose newsfeed is read; pass 0 to read the newsfeed of all joined channels
    , position       :: Maybe NewsfeedPosition.NewsfeedPosition -- ^ Position of the last read message in the newsfeed
    }
  deriving (Eq, Show)

instance I.ShortShow ReadNewsfeed where
  shortShow
    ReadNewsfeed
      { chat_folder_id = chat_folder_id_
      , position       = position_
      }
        = "ReadNewsfeed"
          ++ I.cc
          [ "chat_folder_id" `I.p` chat_folder_id_
          , "position"       `I.p` position_
          ]

instance AT.ToJSON ReadNewsfeed where
  toJSON
    ReadNewsfeed
      { chat_folder_id = chat_folder_id_
      , position       = position_
      }
        = A.object
          [ "@type"          A..= AT.String "readNewsfeed"
          , "chat_folder_id" A..= chat_folder_id_
          , "position"       A..= position_
          ]

defaultReadNewsfeed :: ReadNewsfeed
defaultReadNewsfeed =
  ReadNewsfeed
    { chat_folder_id = Nothing
    , position       = Nothing
    }

