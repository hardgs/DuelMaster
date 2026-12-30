-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15079028, "World Soul - Carbon", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 EARTH Fairy monster from your Deck to your hand, except \"World Soul - Carbon\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "EARTH", names = { "world soul - carbon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
