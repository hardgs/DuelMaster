-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41554273, "Dinomist Rush", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Dinomist\" monster from your Deck, and if you do, it is unaffected by other cards' effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dinomist" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
