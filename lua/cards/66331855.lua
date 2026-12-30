-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66331855, "Morphtronic Datatron", function(c)
  c:ignition{ range = { "monster" }, description = "you can inflict 300 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
