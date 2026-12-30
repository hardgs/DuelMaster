-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27412542, "Abomination's Prison", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Unchained\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "unchained" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Unchained\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "unchained" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
