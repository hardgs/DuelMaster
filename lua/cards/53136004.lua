-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53136004, "Emperor of Prophecy", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack during the turn you activate this effect.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
