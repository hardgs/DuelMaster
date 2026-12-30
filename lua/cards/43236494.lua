-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43236494, "Fairy Tale Prologue: Journey's Dawn", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Beast", attribute = "LIGHT", level = 7, isSynchro = true }, n = { min = 8, max = 8 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
