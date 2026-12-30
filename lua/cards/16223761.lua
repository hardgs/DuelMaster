-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16223761, "Thunder Hand", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (but banish it when it leaves the field)", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
