module TD.Data.NewsfeedAction
  (NewsfeedAction(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.FileType as FileType

-- | Describes an action with a message or a chat from the newsfeed that can't be observed by the server
data NewsfeedAction
  = NewsfeedActionShareMessage -- ^ The message was shared outside of the app
  | NewsfeedActionCopyMessageLink -- ^ A link to the message was copied
  | NewsfeedActionOpenLink -- ^ A link from the message was opened
    { is_in_app :: Maybe Bool -- ^ Pass true if the link was opened in the in-app browser; pass false if the link was opened in an external browser
    }
  | NewsfeedActionOpenMedia -- ^ A media file from the message was opened
    { file_type :: Maybe FileType.FileType -- ^ Type of the opened file; must be one of fileTypeAnimation, fileTypeAudio, fileTypeDocument, fileTypePhoto, fileTypeVideo, fileTypeVideoNote, or fileTypeVoiceNote
    }
  | NewsfeedActionHideChat -- ^ The chat was hidden in the newsfeed
  | NewsfeedActionOpenChat -- ^ The chat was opened from the newsfeed
  | NewsfeedActionOpenMessage -- ^ The message was opened in the chat
  | NewsfeedActionOpenInstantView -- ^ An Instant View of a link from the message was opened
  deriving (Eq, Show)

instance I.ShortShow NewsfeedAction where
  shortShow NewsfeedActionShareMessage
      = "NewsfeedActionShareMessage"
  shortShow NewsfeedActionCopyMessageLink
      = "NewsfeedActionCopyMessageLink"
  shortShow NewsfeedActionOpenLink
    { is_in_app = is_in_app_
    }
      = "NewsfeedActionOpenLink"
        ++ I.cc
        [ "is_in_app" `I.p` is_in_app_
        ]
  shortShow NewsfeedActionOpenMedia
    { file_type = file_type_
    }
      = "NewsfeedActionOpenMedia"
        ++ I.cc
        [ "file_type" `I.p` file_type_
        ]
  shortShow NewsfeedActionHideChat
      = "NewsfeedActionHideChat"
  shortShow NewsfeedActionOpenChat
      = "NewsfeedActionOpenChat"
  shortShow NewsfeedActionOpenMessage
      = "NewsfeedActionOpenMessage"
  shortShow NewsfeedActionOpenInstantView
      = "NewsfeedActionOpenInstantView"

instance AT.FromJSON NewsfeedAction where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "newsfeedActionShareMessage"    -> pure NewsfeedActionShareMessage
      "newsfeedActionCopyMessageLink" -> pure NewsfeedActionCopyMessageLink
      "newsfeedActionOpenLink"        -> parseNewsfeedActionOpenLink v
      "newsfeedActionOpenMedia"       -> parseNewsfeedActionOpenMedia v
      "newsfeedActionHideChat"        -> pure NewsfeedActionHideChat
      "newsfeedActionOpenChat"        -> pure NewsfeedActionOpenChat
      "newsfeedActionOpenMessage"     -> pure NewsfeedActionOpenMessage
      "newsfeedActionOpenInstantView" -> pure NewsfeedActionOpenInstantView
      _                               -> mempty
    
    where
      parseNewsfeedActionOpenLink :: A.Value -> AT.Parser NewsfeedAction
      parseNewsfeedActionOpenLink = A.withObject "NewsfeedActionOpenLink" $ \o -> do
        is_in_app_ <- o A..:?  "is_in_app"
        pure $ NewsfeedActionOpenLink
          { is_in_app = is_in_app_
          }
      parseNewsfeedActionOpenMedia :: A.Value -> AT.Parser NewsfeedAction
      parseNewsfeedActionOpenMedia = A.withObject "NewsfeedActionOpenMedia" $ \o -> do
        file_type_ <- o A..:?  "file_type"
        pure $ NewsfeedActionOpenMedia
          { file_type = file_type_
          }
  parseJSON _ = mempty

instance AT.ToJSON NewsfeedAction where
  toJSON NewsfeedActionShareMessage
      = A.object
        [ "@type" A..= AT.String "newsfeedActionShareMessage"
        ]
  toJSON NewsfeedActionCopyMessageLink
      = A.object
        [ "@type" A..= AT.String "newsfeedActionCopyMessageLink"
        ]
  toJSON NewsfeedActionOpenLink
    { is_in_app = is_in_app_
    }
      = A.object
        [ "@type"     A..= AT.String "newsfeedActionOpenLink"
        , "is_in_app" A..= is_in_app_
        ]
  toJSON NewsfeedActionOpenMedia
    { file_type = file_type_
    }
      = A.object
        [ "@type"     A..= AT.String "newsfeedActionOpenMedia"
        , "file_type" A..= file_type_
        ]
  toJSON NewsfeedActionHideChat
      = A.object
        [ "@type" A..= AT.String "newsfeedActionHideChat"
        ]
  toJSON NewsfeedActionOpenChat
      = A.object
        [ "@type" A..= AT.String "newsfeedActionOpenChat"
        ]
  toJSON NewsfeedActionOpenMessage
      = A.object
        [ "@type" A..= AT.String "newsfeedActionOpenMessage"
        ]
  toJSON NewsfeedActionOpenInstantView
      = A.object
        [ "@type" A..= AT.String "newsfeedActionOpenInstantView"
        ]

