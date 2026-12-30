-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60883493, "Vanquish Soul Snow Devil", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 400 damage to your opponent", operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
  c:activate{ description = "you can Special Summon 1 \"Vanquish Soul\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "vanquish soul" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Inflict 600 damage to your opponent, also this turn, \"Vanquish Soul\" monsters you control cannot be destroyed by card effects.", operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Inflict 800 damage to your opponent", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
  c:activate{ description = "you can destroy all monsters on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
