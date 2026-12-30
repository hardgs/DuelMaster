-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38505587, "Moremarshmallon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Moremarshmallon\" from your hand, Deck, GY, or banishment, except this card", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "moremarshmallon" }, exclude = "this card" }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
