-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34559295, "Iron Draw", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Machine", isEffect = true }, n = { min = 2, max = 2 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
