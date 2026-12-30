-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23829452, "Artmage Power Patron", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Artmage\" Spell/Trap from your Deck to your hand, with a different name from the cards in your GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "artmage" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
