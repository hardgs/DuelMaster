-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71541986, "Xyz Dimension Splash", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon 2 Level 8 WATER monsters from your Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "banished" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "WATER", level = 8 }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
