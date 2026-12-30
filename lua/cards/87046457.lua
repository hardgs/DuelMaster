-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87046457, "Overdoom Line", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "It gains 1000 ATK while this card is face-up on the field.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
