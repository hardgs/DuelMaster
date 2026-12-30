-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76587747, "Time Thief Retrograde", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation, and if you do, attach that card to a \"Time Thief\" Xyz Monster you control as material.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
