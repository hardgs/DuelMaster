-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9024367, "Galaxy Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack directly, and can only attack Dragon-Type monsters.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
