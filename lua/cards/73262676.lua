-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73262676, "\"A\" Cell Scatter Burst", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy it and distribute new A-Counters equal to its Level among your opponent's face-up monsters.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
