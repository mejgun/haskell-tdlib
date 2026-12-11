module TD.Query.EditBotProfileWidgetData
  (EditBotProfileWidgetData(..)
  , defaultEditBotProfileWidgetData
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

-- | Edits public data of the profile widget of the bot; for bots only. Returns 'TD.Data.Ok.Ok'
data EditBotProfileWidgetData
  = EditBotProfileWidgetData
    { public_data :: Maybe T.Text -- ^ New public data of the widget
    , cache_time  :: Maybe Int    -- ^ Time during which the public data can be cached, in seconds; 5-3600. Pass 0 to keep the current value, which is 30 by default
    }
  deriving (Eq, Show)

instance I.ShortShow EditBotProfileWidgetData where
  shortShow
    EditBotProfileWidgetData
      { public_data = public_data_
      , cache_time  = cache_time_
      }
        = "EditBotProfileWidgetData"
          ++ I.cc
          [ "public_data" `I.p` public_data_
          , "cache_time"  `I.p` cache_time_
          ]

instance AT.ToJSON EditBotProfileWidgetData where
  toJSON
    EditBotProfileWidgetData
      { public_data = public_data_
      , cache_time  = cache_time_
      }
        = A.object
          [ "@type"       A..= AT.String "editBotProfileWidgetData"
          , "public_data" A..= public_data_
          , "cache_time"  A..= cache_time_
          ]

defaultEditBotProfileWidgetData :: EditBotProfileWidgetData
defaultEditBotProfileWidgetData =
  EditBotProfileWidgetData
    { public_data = Nothing
    , cache_time  = Nothing
    }

