-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94944637, "Doom Shaman", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Fiend-Type monster from your hand or from either Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "hand", filter = { where = "hand", who = "both", kind = "monster", race = "Fiend" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
