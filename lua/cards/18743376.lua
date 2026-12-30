-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18743376, "Metaphys Tyrant Dragon", function(c)
  c:trigger{ range = { "banished" }, description = "Special Summon 1 \"Metaphys\" monster from your hand, but banish it during the End Phase of the next turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "banished" } }) end, event = "banished", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "metaphys" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
