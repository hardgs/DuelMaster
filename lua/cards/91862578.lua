-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91862578, "Enraged Muka Muka", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 400 ATK and DEF for each card in your hand.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 400, def = 0, dur = "permanent" }) end }
end)
