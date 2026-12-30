-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40237839, "Winged Kuriboh Sabatiel LV10", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Polymerization\" Spell or \"Fusion\" Spell from your Deck to your hand", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "polymerization" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
