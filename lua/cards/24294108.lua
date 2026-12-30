-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24294108, "Burning Land", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "chain" }, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spell" }, n = { min = 1, max = 1 } } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
