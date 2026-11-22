module TD.Data.TextCompositionParameters
  ( TextCompositionParameters(..)    
  , defaultTextCompositionParameters 
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

data TextCompositionParameters
  = TextCompositionParameters -- ^ Describes parameters of text composition with AI
    { translate_to_language_code :: Maybe T.Text -- ^ Language code to which the text will be translated; may be empty if none. See translateText.to_language_code for the list of supported values
    , style_name                 :: Maybe T.Text -- ^ Name of the style of the resulting text; may be empty if none. Handle updateTextCompositionStyles to get the list of supported styles
    , add_emojis                 :: Maybe Bool   -- ^ True, if emoji will be added to the text
    , fix_text                   :: Maybe Bool   -- ^ True, if the text will be fixed in the same way as by fixTextWithAi
    }
  deriving (Eq, Show)

instance I.ShortShow TextCompositionParameters where
  shortShow TextCompositionParameters
    { translate_to_language_code = translate_to_language_code_
    , style_name                 = style_name_
    , add_emojis                 = add_emojis_
    , fix_text                   = fix_text_
    }
      = "TextCompositionParameters"
        ++ I.cc
        [ "translate_to_language_code" `I.p` translate_to_language_code_
        , "style_name"                 `I.p` style_name_
        , "add_emojis"                 `I.p` add_emojis_
        , "fix_text"                   `I.p` fix_text_
        ]

instance AT.FromJSON TextCompositionParameters where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "textCompositionParameters" -> parseTextCompositionParameters v
      _                           -> mempty
    
    where
      parseTextCompositionParameters :: A.Value -> AT.Parser TextCompositionParameters
      parseTextCompositionParameters = A.withObject "TextCompositionParameters" $ \o -> do
        translate_to_language_code_ <- o A..:?  "translate_to_language_code"
        style_name_                 <- o A..:?  "style_name"
        add_emojis_                 <- o A..:?  "add_emojis"
        fix_text_                   <- o A..:?  "fix_text"
        pure $ TextCompositionParameters
          { translate_to_language_code = translate_to_language_code_
          , style_name                 = style_name_
          , add_emojis                 = add_emojis_
          , fix_text                   = fix_text_
          }
  parseJSON _ = mempty

instance AT.ToJSON TextCompositionParameters where
  toJSON TextCompositionParameters
    { translate_to_language_code = translate_to_language_code_
    , style_name                 = style_name_
    , add_emojis                 = add_emojis_
    , fix_text                   = fix_text_
    }
      = A.object
        [ "@type"                      A..= AT.String "textCompositionParameters"
        , "translate_to_language_code" A..= translate_to_language_code_
        , "style_name"                 A..= style_name_
        , "add_emojis"                 A..= add_emojis_
        , "fix_text"                   A..= fix_text_
        ]

defaultTextCompositionParameters :: TextCompositionParameters
defaultTextCompositionParameters =
  TextCompositionParameters
    { translate_to_language_code = Nothing
    , style_name                 = Nothing
    , add_emojis                 = Nothing
    , fix_text                   = Nothing
    }

