-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20032555, "Gimmick Puppet Egg Head", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 800 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
