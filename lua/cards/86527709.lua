-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86527709, "Insect Invitation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle them into the Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Insect" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
