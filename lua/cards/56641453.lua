-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56641453, "Cocoon Veil", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Neo-Spacian\" monster written on the \"Chrysalis\" monster you Tributed from your hand, Deck or from either player's Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "hand", filter = { where = "hand", who = "both", kind = "monster", names = { "neo-spacian" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
