-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57232301, "Shadow Severing Strike", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effects of 1 face-up Spell/Trap on the field until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
