-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3117804, "Superheavy Samurai Big Benkei", function(c)
  c:ignition{ range = { "monster" }, description = "You can change its battle position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "toggle" }) end }
end)
