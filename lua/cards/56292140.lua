-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56292140, "Number 51: Finisher the Strong Arm", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:ignition{ range = { "monster" }, description = "You can destroy all cards your opponent controls.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) and kit.check_cond(g, { t = "and", c = { { t = "phase", phase = "battle", who = "me" }, { t = "phaseEnd" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
