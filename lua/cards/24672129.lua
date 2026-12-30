-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24672129, "Aroma Strategy", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
  c:activate{ description = "You can Special Summon 1 \"Harpie\" monster from your Deck or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "harpie" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
