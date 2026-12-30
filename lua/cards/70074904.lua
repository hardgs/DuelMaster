-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70074904, "D.D. Assailant", function(c)
  c:ignition{ range = { "monster" }, description = "Banish that monster", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
