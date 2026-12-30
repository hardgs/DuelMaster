-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31222701, "Wavering Eyes", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:activate{ range = { "hand" }, description = "You can banish 1 card on the field.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Wavering Eyes\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "wavering eyes" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
