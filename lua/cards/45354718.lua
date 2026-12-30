-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45354718, "Lyrilusc - Bird Call", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Take 1 \"Lyrilusc\" monster from your Deck, and either add it to your hand or send it to the GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "lyrilusc" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"Lyrilusc\" monster with a different name from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "lyrilusc" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
