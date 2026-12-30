-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64576557, "Triamid Loading", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Triamid\" Spell/Trap from your Deck to your hand, except \"Triamid Loading\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "triamid" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Triamid\" monster with a different name from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "triamid" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
