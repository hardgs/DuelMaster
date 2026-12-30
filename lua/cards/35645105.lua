-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35645105, "Infinitrack Harvester", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Infinitrack\" monster from your Deck to your hand, except \"Infinitrack Harvester\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "infinitrack" }, exclude = "infinitrack harvester" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
