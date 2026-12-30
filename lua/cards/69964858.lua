-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69964858, "Witchcrafter Pupils", function(c)
  c:ignition{ range = { "monster" }, description = "Add 1 \"Witchcrafter\" Spell from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "witchcrafter" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
