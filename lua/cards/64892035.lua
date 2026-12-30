-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64892035, "Tardy Orc", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack the turn it is Normal Summoned.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
