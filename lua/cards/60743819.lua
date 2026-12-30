-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60743819, "Fiend Griefing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "shuffle it into the Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
