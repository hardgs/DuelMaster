-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10239627, "Magical Abductor", function(c)
  c:ignition{ range = { "spell" }, description = "add 1 Pendulum Monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", typeInc = "Pendulum", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "add 1 Level 1 Spellcaster monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", level = 1, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
