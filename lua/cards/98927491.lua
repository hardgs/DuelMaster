-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98927491, "Ambulance Rescueroid", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon that monster in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)
