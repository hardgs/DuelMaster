-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63120904, "Orca Mega-Fortress of Darkness", function(c)
  c:ignition{ range = { "monster" }, description = "destroy 1 monster on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
