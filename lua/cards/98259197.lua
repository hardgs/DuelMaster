-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98259197, "Ojamuscle", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 1000 ATK for each monster destroyed this way.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
