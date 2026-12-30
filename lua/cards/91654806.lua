-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91654806, "Cosmos Channelling", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Machine monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Machine" }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
