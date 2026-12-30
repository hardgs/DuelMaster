-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24919805, "Ruffian Railcar", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 10 EARTH Machine monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", attribute = "EARTH", level = 10, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
