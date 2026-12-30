-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21521304, "Number 39: Utopia Beyond", function(c)
  c:quick{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, names = { "utopia" }, isXyz = true } }) end, operation = function(g) kit.op(g, { op = "heal", n = 1250, who = "me" }) end }
end)
