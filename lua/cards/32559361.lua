-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32559361, "Number C9: Chaos Dyson Sphere", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 300 damage to your opponent for each Xyz Material attached to this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "inflict 800 damage to your opponent for each.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
