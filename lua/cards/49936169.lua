-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49936169, "U.A. Locker Room", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to the hand, and if you do, you gain 500 LP", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "u.a." } } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
