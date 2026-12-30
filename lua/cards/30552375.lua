-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30552375, "Grid Rod", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 300 ATK, it is unaffected by your opponent's card effects, also the first time it would be destroyed by battle each turn, it is not destroyed.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
