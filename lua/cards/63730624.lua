-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63730624, "Double Tool C&D", function(c)
  c:quick{ range = { "monster" }, description = "It gains 1000 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
