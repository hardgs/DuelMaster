-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58131925, "Blackwing - Damascus the Polar Night", function(c)
  c:quick{ range = { "monster" }, description = "it gains 500 ATK until the End Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
