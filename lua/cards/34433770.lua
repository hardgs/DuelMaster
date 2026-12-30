-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34433770, "Sky Striker Special Maneuver - Lemnisgate!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle them into the Deck, then, for every 3 shuffled cards", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "sky striker ace" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
