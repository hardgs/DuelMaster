-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72932673, "Abyss-scale of the Mizuchi", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 800 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) end }
end)
