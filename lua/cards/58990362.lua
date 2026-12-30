-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58990362, "Zefraniu, Secret of the Yang Zing", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Yang Zing\" or \"Zefra\" Spell/Trap from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "yang zing" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
