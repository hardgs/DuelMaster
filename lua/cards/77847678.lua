-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77847678, "Shien's Scheme", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon up to 2 \"Six Samurai\" monsters from your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "six samurai" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
