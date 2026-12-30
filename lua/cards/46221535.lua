-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46221535, "Drill Armed Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 Dragon monster from your Deck to your hand with a Level equal to the number banished, except \"Drill Armed Dragon\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "drill armed dragon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
