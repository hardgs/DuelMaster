-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94689206, "Block Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can add up to 3 Rock monsters from your Deck to your hand, whose total Levels equal 8.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Rock", exclude = "deck" }, n = { min = 0, max = 3 } }, reveal = true }) end }
end)
