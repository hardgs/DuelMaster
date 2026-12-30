-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95714077, "Wind-Up Factory", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 Level 4 or lower \"Wind-Up\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "WIND", names = { "wind-up" }, levelMax = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
