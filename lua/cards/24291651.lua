-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24291651, "Ganbara Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can change it to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
