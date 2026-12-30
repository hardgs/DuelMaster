-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36320744, "Angelica, Princess of Noble Arms", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Horn of Olifant\", or 1 card that mentions \"Infernoble Knight Emperor Charles\", from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "horn of olifant" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
