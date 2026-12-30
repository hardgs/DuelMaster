-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17535764, "Gokipole", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 4 Insect monster from your Deck to your hand, then, if you added a Normal Monster", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Insect", level = 4, isNormal = true, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon it, then you can destroy 1 monster on the field with ATK greater than or equal to that Special Summoned monster's.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
