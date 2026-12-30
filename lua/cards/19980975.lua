-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19980975, "Diamond-Dust Cyclone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy it and then draw 1 card for every 4 Fog Counters that were on it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
