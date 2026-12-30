-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25661743, "Prohibited Power Patron Portal - Terminus", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can add 1 DARK Fairy monster from your Deck to your hand, also you cannot declare attacks for the rest of this turn, except with \"Power Patron\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "DARK", names = { "power patron" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
