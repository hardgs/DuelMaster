-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60627999, "Sanguine Swamp", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spelltrap" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
