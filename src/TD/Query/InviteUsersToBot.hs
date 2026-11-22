module TD.Query.InviteUsersToBot
  (InviteUsersToBot(..)
  , defaultInviteUsersToBot
  ) where

import qualified Data.Aeson as A
import qualified Data.Aeson.Types as AT
import qualified TD.Lib.Internal as I

-- | Invites users to private chats with a bot owned by the current user. Can be called only if userTypeBot.can_be_edited == true. Each invited user will receive a message of the type messageBotInvite, and the bot will be able to send messages to that user. The request succeeds if at least one user was invited. Returns 'TD.Data.Ok.Ok'
data InviteUsersToBot
  = InviteUsersToBot
    { bot_user_id :: Maybe Int   -- ^ Identifier of the bot
    , user_ids    :: Maybe [Int] -- ^ Identifiers of the users to invite; 1-10 different users
    }
  deriving (Eq, Show)

instance I.ShortShow InviteUsersToBot where
  shortShow
    InviteUsersToBot
      { bot_user_id = bot_user_id_
      , user_ids    = user_ids_
      }
        = "InviteUsersToBot"
          ++ I.cc
          [ "bot_user_id" `I.p` bot_user_id_
          , "user_ids"    `I.p` user_ids_
          ]

instance AT.ToJSON InviteUsersToBot where
  toJSON
    InviteUsersToBot
      { bot_user_id = bot_user_id_
      , user_ids    = user_ids_
      }
        = A.object
          [ "@type"       A..= AT.String "inviteUsersToBot"
          , "bot_user_id" A..= bot_user_id_
          , "user_ids"    A..= user_ids_
          ]

defaultInviteUsersToBot :: InviteUsersToBot
defaultInviteUsersToBot =
  InviteUsersToBot
    { bot_user_id = Nothing
    , user_ids    = Nothing
    }

