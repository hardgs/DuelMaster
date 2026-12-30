-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56931015, "Gravity Behemoth", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack the turn you activate this effect.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
