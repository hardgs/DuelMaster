-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17016131, "Pride of the Plunder Patroll", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ description = "Your opponent draws 1 card, then you look at their hand and send 1 monster from it to the GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "plunder patroll" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
