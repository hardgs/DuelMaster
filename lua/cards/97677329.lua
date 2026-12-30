-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97677329, "Backup Supervisor", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Cyberse monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Cyberse" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Backup Secretary\" from your hand, Deck, or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "backup secretary" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
