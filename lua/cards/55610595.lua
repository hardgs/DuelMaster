-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55610595, "Blackwing - Pinaki the Waxing Moon", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Blackwing\" monster from your Deck to your hand, except \"Blackwing - Pinaki the Waxing Moon\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "blackwing" }, exclude = "blackwing - pinaki the waxing moon" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
