-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49352945, "Elemental HERO Storm Neos", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all Spell and Trap Cards on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "spelltrap", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
