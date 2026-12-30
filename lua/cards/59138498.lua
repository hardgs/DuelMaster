-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59138498, "Martyr of the Sacred Beasts", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Martyr of the Sacred Beasts\" from your hand, Deck, and/or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "martyr of the sacred beasts" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
