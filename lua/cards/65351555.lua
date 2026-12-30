-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65351555, "Basiltrice, Familiar of the Evil Eye", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "hand", who = "me", kind = "monster", names = { "evil eye" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
