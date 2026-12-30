-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73574678, "Amazoness Blowpiper", function(c)
  c:ignition{ range = { "monster" }, description = "It loses 500 ATK until the end of this turn.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) end }
end)
