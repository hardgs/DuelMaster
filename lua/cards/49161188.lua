-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49161188, "Gilti-Gearfried the Magical Steel Knight", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can negate that effect", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
