-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28531163, "Apocavities", function(c)
  c:ignition{ range = { "monster" }, description = "It loses 500 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "Its ATK becomes 0.", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
  c:ignition{ range = { "monster" }, description = "Its effects are negated.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
