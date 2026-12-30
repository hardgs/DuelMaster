-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6821579, "R.B. VALCan Booster", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"R.B.\" Spell from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "r.b." } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"R.B.\" monster from your hand or GY in Defense Position", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "r.b." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
