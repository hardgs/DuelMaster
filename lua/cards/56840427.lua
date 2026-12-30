-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56840427, "Number C39: Utopia Ray", function(c)
  c:ignition{ range = { "monster" }, description = "it gains 500 ATK and 1 monster your opponent controls loses 1000 ATK, until the End Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
