-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90965652, "Dimer Synthesis", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Catalyst Field\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "catalyst field" } }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "burnout" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
