-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49684352, "Double Iris Magician", function(c)
  c:ignition{ range = { "spell" }, description = "destroy this card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Pendulumgraph\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "pendulumgraph" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
