-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18458255, "Dream Tower of Princess Nemleria", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 2 Level 10 Beast monsters with different names from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", level = 10, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
