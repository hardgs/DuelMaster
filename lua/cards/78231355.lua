-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78231355, "Dragonmaid Hospitality", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Dragonmaid\" monster from your hand or GY in Defense Position, then", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "dragonmaid" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
