-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34130561, "Gaia the Magical Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 Dragon monster from your hand or GY in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", race = "Dragon", level = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
