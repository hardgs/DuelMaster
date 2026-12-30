-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37961969, "Tearlaments Havnis", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)
