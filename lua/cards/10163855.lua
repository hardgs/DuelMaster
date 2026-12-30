-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10163855, "Shell Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to Defense Position", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 8 Rock monster from your Deck to your hand, or if \"Fossil Fusion\" is in your GY", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Rock", names = { "fossil fusion" }, level = 8, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon it instead.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
