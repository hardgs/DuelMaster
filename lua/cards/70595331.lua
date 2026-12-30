-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70595331, "Il Blud", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Zombie monster from your hand or either GY, but if this card leaves the field", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "hand", filter = { where = "hand", who = "both", kind = "monster", race = "Zombie" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
