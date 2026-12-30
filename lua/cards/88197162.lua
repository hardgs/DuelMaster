-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88197162, "Soul Transition", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 face-up Level 4 Normal Summoned/Set monster;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", faceUp = true, level = 4 } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
