-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4939890, "Shaddoll Hedgehog", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Shaddoll\" Spell/Trap from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "shaddoll" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Shaddoll\" monster from your Deck to your hand, except \"Shaddoll Hedgehog\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "shaddoll" }, exclude = "shaddoll hedgehog" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
