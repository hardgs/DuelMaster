-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81954378, "Reaper Scythe - Dreadscythe", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 500 ATK for each monster in the Graveyards.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
