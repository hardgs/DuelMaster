-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63422098, "Giganticastle", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 200 ATK and DEF for each non-Tuner Synchro Material Monster used to Synchro Summon this card.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 200, def = 0, dur = "permanent" }) end }
end)
