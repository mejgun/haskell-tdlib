module TD.Query.GetSpeechRecognitionModels
  (GetSpeechRecognitionModels(..)
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Returns the newest models for on-device speech recognition supported by the given version of the speech recognition library, including models for speech language and voice activity detection. If the request fails or no models are returned, then built-in models or recognizeSpeech must be used instead. The method is supposed to be called after an application update, before the first on-device speech recognition, and from application settings. On-device speech recognition can be used only if getOption("can_recognize_speech") is true. Returns 'TD.Data.SpeechRecognitionModels.SpeechRecognitionModels'
data GetSpeechRecognitionModels
  = GetSpeechRecognitionModels
    { version :: Maybe Int -- ^ Version of the speech recognition library built into the application; must be positive
    }
  deriving (Eq, Show)

instance I.ShortShow GetSpeechRecognitionModels where
  shortShow
    GetSpeechRecognitionModels
      { version = version_
      }
        = "GetSpeechRecognitionModels"
          ++ I.cc
          [ "version" `I.p` version_
          ]

instance AT.ToJSON GetSpeechRecognitionModels where
  toJSON
    GetSpeechRecognitionModels
      { version = version_
      }
        = A.object
          [ "@type"   A..= AT.String "getSpeechRecognitionModels"
          , "version" A..= version_
          ]

