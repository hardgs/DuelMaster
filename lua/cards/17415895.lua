-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17415895, "Volcanic Slicer", function(c)
  c:ignition{ range = { "monster" }, description = "you can inflict 500 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
