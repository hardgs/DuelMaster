-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2618045, "Photon Chargeman", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack the turn you activate this effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
