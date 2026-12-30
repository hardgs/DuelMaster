-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91559748, "Prickle Fairy", function(c)
  c:ignition{ range = { "monster" }, description = "Change that monster to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
