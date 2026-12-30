-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24073068, "Gouki Suprex", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Gouki\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gouki" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gouki\" card from your Deck to your hand, except \"Gouki Suprex\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gouki" }, exclude = "gouki suprex" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
