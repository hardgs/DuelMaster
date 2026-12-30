-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59778096, "World Legacy Bestowal", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add 1 Cyberse monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Cyberse", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
