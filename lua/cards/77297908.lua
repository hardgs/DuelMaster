-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77297908, "Abyss Playhouse - Fantastic Theater", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Abyss Script\" Spell from your Deck to your hand, with a different name than that revealed Spell.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "abyss script" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
