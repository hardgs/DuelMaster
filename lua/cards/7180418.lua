-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7180418, "Armor Exe", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack in the same turn it is Normal Summoned, Flip Summoned, or Special Summoned.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
