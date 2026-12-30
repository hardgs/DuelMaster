-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68159562, "Madolche Promenade", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "negate the effects of that opponent's card until the end of this turn", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, names = { "madolche" } } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
