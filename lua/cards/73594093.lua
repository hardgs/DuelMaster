-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73594093, "Metalfoes Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can shuffle it into the Deck", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
