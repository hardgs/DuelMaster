-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55428811, "Fifth Hope", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle them into the Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 5, max = 5 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "elemental hero" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
