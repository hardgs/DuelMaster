-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74063034, "Invocation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle this card into the Deck", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", names = { "aleister the invoker" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
