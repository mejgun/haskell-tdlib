module TD.Query.SetChatTextCompositionParameters
  (SetChatTextCompositionParameters(..)
  , defaultSetChatTextCompositionParameters
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified TD.Data.TextCompositionParameters as TextCompositionParameters

-- | Changes default parameters for text composition with AI in a chat; not supported in secret chats. Returns 'TD.Data.Ok.Ok'
data SetChatTextCompositionParameters
  = SetChatTextCompositionParameters
    { chat_id                     :: Maybe Int                                                 -- ^ Chat identifier
    , text_composition_parameters :: Maybe TextCompositionParameters.TextCompositionParameters -- ^ New default parameters; pass null to reset them
    }
  deriving (Eq, Show)

instance I.ShortShow SetChatTextCompositionParameters where
  shortShow
    SetChatTextCompositionParameters
      { chat_id                     = chat_id_
      , text_composition_parameters = text_composition_parameters_
      }
        = "SetChatTextCompositionParameters"
          ++ I.cc
          [ "chat_id"                     `I.p` chat_id_
          , "text_composition_parameters" `I.p` text_composition_parameters_
          ]

instance AT.ToJSON SetChatTextCompositionParameters where
  toJSON
    SetChatTextCompositionParameters
      { chat_id                     = chat_id_
      , text_composition_parameters = text_composition_parameters_
      }
        = A.object
          [ "@type"                       A..= AT.String "setChatTextCompositionParameters"
          , "chat_id"                     A..= chat_id_
          , "text_composition_parameters" A..= text_composition_parameters_
          ]

defaultSetChatTextCompositionParameters :: SetChatTextCompositionParameters
defaultSetChatTextCompositionParameters =
  SetChatTextCompositionParameters
    { chat_id                     = Nothing
    , text_composition_parameters = Nothing
    }

