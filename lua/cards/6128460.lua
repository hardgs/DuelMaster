-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6128460, "Wightbaking", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 2 monsters with different names from your Deck to your hand, except \"Wightbaking\", that are either \"Skull Servant\" or mention it", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "wightbaking" }, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
