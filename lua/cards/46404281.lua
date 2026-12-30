-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46404281, "Laval Magma Cannoneer", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
