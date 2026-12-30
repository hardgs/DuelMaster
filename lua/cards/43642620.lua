-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43642620, "Zombie Mammoth", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card if you do not have a Zombie-Type monster in your Graveyard.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
