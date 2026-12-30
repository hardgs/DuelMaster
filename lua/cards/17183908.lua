-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17183908, "Yang Zing Path", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "yang zing" } } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
