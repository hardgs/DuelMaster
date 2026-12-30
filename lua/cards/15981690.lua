-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15981690, "Carboneddon", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 1000 ATK during damage calculation only.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
