-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63504681, "Number 86: Heroic Champion - Rhongomyniad", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:ignition{ range = { "monster" }, description = "Your opponent cannot Normal or Special Summon monsters.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy all cards your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
