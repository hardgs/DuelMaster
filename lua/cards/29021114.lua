-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29021114, "Silver Gadget", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 Machine monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Machine", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 \"Gadget\" monster from your Deck, except \"Silver Gadget\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gadget" }, exclude = "silver gadget", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
