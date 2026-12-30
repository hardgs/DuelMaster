-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74055055, "Oil", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add them to your hand.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "FIRE", levelMax = 4 } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
