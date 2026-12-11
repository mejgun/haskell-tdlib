module TD.Data.BotProfileWidget
  (BotProfileWidget(..)) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I
import qualified Data.Text as T

data BotProfileWidget
  = BotProfileWidget -- ^ Describes a widget that must be shown instead of the bot's profile
    { html                        :: Maybe T.Text -- ^ HTML code of the widget
    , public_data                 :: Maybe T.Text -- ^ Public data of the widget
    , chat_data                   :: Maybe T.Text -- ^ Data of the widget that is specific to the current user
    , is_bot_started              :: Maybe Bool   -- ^ True, if the current user has started the bot. If false, then the widget must be initialized without information about the current user and their TON wallet, and can_send_queries is always false
    , can_send_queries            :: Maybe Bool   -- ^ True, if the widget can send queries to the bot
    , can_send_background_queries :: Maybe Bool   -- ^ True, if the widget can send queries to the bot in the background
    }
  deriving (Eq, Show)

instance I.ShortShow BotProfileWidget where
  shortShow BotProfileWidget
    { html                        = html_
    , public_data                 = public_data_
    , chat_data                   = chat_data_
    , is_bot_started              = is_bot_started_
    , can_send_queries            = can_send_queries_
    , can_send_background_queries = can_send_background_queries_
    }
      = "BotProfileWidget"
        ++ I.cc
        [ "html"                        `I.p` html_
        , "public_data"                 `I.p` public_data_
        , "chat_data"                   `I.p` chat_data_
        , "is_bot_started"              `I.p` is_bot_started_
        , "can_send_queries"            `I.p` can_send_queries_
        , "can_send_background_queries" `I.p` can_send_background_queries_
        ]

instance AT.FromJSON BotProfileWidget where
  parseJSON v@(AT.Object obj) = do
    t <- obj A..: "@type" :: AT.Parser String

    case t of
      "botProfileWidget" -> parseBotProfileWidget v
      _                  -> mempty
    
    where
      parseBotProfileWidget :: A.Value -> AT.Parser BotProfileWidget
      parseBotProfileWidget = A.withObject "BotProfileWidget" $ \o -> do
        html_                        <- o A..:?  "html"
        public_data_                 <- o A..:?  "public_data"
        chat_data_                   <- o A..:?  "chat_data"
        is_bot_started_              <- o A..:?  "is_bot_started"
        can_send_queries_            <- o A..:?  "can_send_queries"
        can_send_background_queries_ <- o A..:?  "can_send_background_queries"
        pure $ BotProfileWidget
          { html                        = html_
          , public_data                 = public_data_
          , chat_data                   = chat_data_
          , is_bot_started              = is_bot_started_
          , can_send_queries            = can_send_queries_
          , can_send_background_queries = can_send_background_queries_
          }
  parseJSON _ = mempty

