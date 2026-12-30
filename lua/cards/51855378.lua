-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51855378, "Junk Blader", function(c)
  c:ignition{ range = { "monster" }, description = "this card gains 400 ATK until the end of this turn.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 400, def = 0, dur = "end_turn" }) end }
end)
