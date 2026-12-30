-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13533678, "Spright Jet", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", level = 2 }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Spright\" Spell/Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spright" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
