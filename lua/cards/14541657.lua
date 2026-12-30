-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14541657, "Twilight Ninja Shingetsu", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Ninja\" monster from your Deck to your hand, except \"Twilight Ninja Shingetsu\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ninja" }, exclude = "twilight ninja shingetsu" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
