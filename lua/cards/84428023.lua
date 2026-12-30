-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84428023, "Wattjustment", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 800 ATK, also its effects are negated.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
