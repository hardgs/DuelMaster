-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23147658, "Weathering Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Fossil Fusion\", or 1 card that specifically lists \"Fossil Fusion\" in its text except \"Weathering Soldier\", from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fossil fusion" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
