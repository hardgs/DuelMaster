-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33407125, "Labrynth Labyrinth", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy 1 card on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 Fiend monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fiend" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
