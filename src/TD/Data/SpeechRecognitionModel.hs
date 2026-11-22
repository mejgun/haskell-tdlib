module TD.Data.SpeechRecognitionModel
  (SpeechRecognitionModel(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.Document as Document
import qualified Data.Text as T

data SpeechRecognitionModel
  = SpeechRecognitionModel -- ^ Describes a model for on-device speech recognition
    { document       :: Maybe Document.Document -- ^ The file with the model
    , language_codes :: Maybe [T.Text]          -- ^ IETF language tags of the languages supported by the model
    , version        :: Maybe Int               -- ^ The minimum version of the speech recognition library that supports the model
    }
  deriving (Eq, Show)

instance I.ShortShow SpeechRecognitionModel where
  shortShow SpeechRecognitionModel
    { document       = document_
    , language_codes = language_codes_
    , version        = version_
    }
      = "SpeechRecognitionModel"
        ++ I.cc
        [ "document"       `I.p` document_
        , "language_codes" `I.p` language_codes_
        , "version"        `I.p` version_
        ]

instance AT.FromJSON SpeechRecognitionModel where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "speechRecognitionModel" -> parseSpeechRecognitionModel v
      _                        -> mempty
    
    where
      parseSpeechRecognitionModel :: A.Value -> AT.Parser SpeechRecognitionModel
      parseSpeechRecognitionModel = A.withObject "SpeechRecognitionModel" $ \o -> do
        document_       <- o A..:?  "document"
        language_codes_ <- o A..:?  "language_codes"
        version_        <- o A..:?  "version"
        pure $ SpeechRecognitionModel
          { document       = document_
          , language_codes = language_codes_
          , version        = version_
          }
  parseJSON _ = mempty

