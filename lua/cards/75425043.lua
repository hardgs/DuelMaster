-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75425043, "PSY-Framegear Alpha", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, add 1 \"PSY-Frame\" card from your Deck to your hand, except \"PSY-Framegear Alpha\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "psy-frame" }, exclude = "psy-framegear alpha" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
