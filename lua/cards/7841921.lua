-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7841921, "Charging Gaia the Fierce Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Black Luster Soldier\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "black luster soldier" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
