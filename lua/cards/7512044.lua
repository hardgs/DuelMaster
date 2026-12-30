-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7512044, "Gather Your Mind", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Gather Your Mind\" card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gather your mind" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
