-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1595137, "Evolved Daneen", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"GMX\" card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gmx" } }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "heal", n = 1500, who = "me" }) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
