-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31975743, "Ape Magician", function(c)
  c:ignition{ range = { "monster" }, description = "It cannot change its battle position this turn.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_change_position", dur = "end_turn" }) end }
end)
