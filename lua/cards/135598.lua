-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(135598, "Key Mouse", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Level 3 or lower Beast-Type monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", levelMax = 3, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
