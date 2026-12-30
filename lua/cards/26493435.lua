-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26493435, "Onomatopia", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Zubaba\", \"Gagaga\", \"Gogogo\", or \"Dododo\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "zubaba" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
