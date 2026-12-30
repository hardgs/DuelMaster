-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89055154, "Power Angel Valkyria", function(c)
  c:ignition{ range = { "monster" }, description = "Add 1 LIGHT Fairy monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "LIGHT", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
