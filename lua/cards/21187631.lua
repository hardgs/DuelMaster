-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21187631, "Altergeist Dragvirion", function(c)
  c:ignition{ range = { "monster" }, description = "negate that attack.", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
