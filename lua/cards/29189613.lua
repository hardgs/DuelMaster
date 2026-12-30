-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29189613, "Aroma Gardening", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can gain 1000 LP.", operation = function(g) kit.op(g, { op = "heal", n = 1000, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Aroma\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "aroma" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
