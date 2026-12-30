-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5605529, "Vaalmonica Scelta", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 500 LP", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "you can place 1 card from your hand on the bottom of the Deck, then draw 2 cards.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 1, max = 1 } }, pos = "bottom" }) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "you can add 1 \"Vaalmonica\" Spell/Trap from your Deck to your hand, except \"Vaalmonica Scelta\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vaalmonica" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
