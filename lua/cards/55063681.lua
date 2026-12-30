-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55063681, "Power Supplier", function(c)
  c:ignition{ range = { "monster" }, description = "It gains 400 ATK while you control this face-up card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 400, def = 0, dur = "permanent" }) end }
end)
