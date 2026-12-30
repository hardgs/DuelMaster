-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64910482, "T.G. Cyber Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"T.G.\" monster from your Deck to your hand, except \"T.G. Cyber Magician\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "t.g." }, exclude = "t.g. cyber magician" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
