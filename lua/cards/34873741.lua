-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34873741, "Kuribon the Fairy Spirit", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand, and if you do, it is treated as a Tuner.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Fairy", attribute = "LIGHT", names = { "ancient fairy dragon" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
