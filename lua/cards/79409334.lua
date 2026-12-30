-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79409334, "Black Stego", function(c)
  c:ignition{ range = { "monster" }, description = "Change this card to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
end)
