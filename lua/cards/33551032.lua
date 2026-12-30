-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33551032, "Umbral Horror Unform", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Umbral Horror\" monsters from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "umbral horror" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
