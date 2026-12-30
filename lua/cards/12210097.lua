-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12210097, "Mitsurugi Sacred Boundary", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle them into the Deck, then if your opponent controls a monster, make them Tribute 1 monster they control (their choice).", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 4, max = 4 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "mitsurugi" }, exclude = "mitsurugi sacred boundary" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
