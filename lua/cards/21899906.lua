-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21899906, "Elegant Tri-Mirror", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Harpie\" monster from your Deck to your hand, then if only your opponent controls a monster", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "harpie" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"Harpie Lady\", or 1 monster that mentions it, from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "harpie lady" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
