module TD.Data.SpeechRecognitionModels
  (SpeechRecognitionModels(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.SpeechRecognitionModel as SpeechRecognitionModel
import qualified TD.Data.Document as Document

data SpeechRecognitionModels
  = SpeechRecognitionModels -- ^ Contains models for on-device speech recognition
    { models                         :: Maybe [SpeechRecognitionModel.SpeechRecognitionModel] -- ^ The list of models for speech recognition
    , language_detection_model       :: Maybe Document.Document                               -- ^ The file with the model for speech language detection; may be null if none
    , voice_activity_detection_model :: Maybe Document.Document                               -- ^ The file with the model for voice activity detection; may be null if none
    }
  deriving (Eq, Show)

instance I.ShortShow SpeechRecognitionModels where
  shortShow SpeechRecognitionModels
    { models                         = models_
    , language_detection_model       = language_detection_model_
    , voice_activity_detection_model = voice_activity_detection_model_
    }
      = "SpeechRecognitionModels"
        ++ I.cc
        [ "models"                         `I.p` models_
        , "language_detection_model"       `I.p` language_detection_model_
        , "voice_activity_detection_model" `I.p` voice_activity_detection_model_
        ]

instance AT.FromJSON SpeechRecognitionModels where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "speechRecognitionModels" -> parseSpeechRecognitionModels v
      _                         -> mempty
    
    where
      parseSpeechRecognitionModels :: A.Value -> AT.Parser SpeechRecognitionModels
      parseSpeechRecognitionModels = A.withObject "SpeechRecognitionModels" $ \o -> do
        models_                         <- o A..:?  "models"
        language_detection_model_       <- o A..:?  "language_detection_model"
        voice_activity_detection_model_ <- o A..:?  "voice_activity_detection_model"
        pure $ SpeechRecognitionModels
          { models                         = models_
          , language_detection_model       = language_detection_model_
          , voice_activity_detection_model = voice_activity_detection_model_
          }
  parseJSON _ = mempty

