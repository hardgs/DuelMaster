-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38528901, "Shock Troops of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it, and add 1 \"Ice Barrier\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
