-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79966218, "Princess Dracaena, the Thirsting Tree", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, and if you do, it becomes that sent monster's Level.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dragon" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
