-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94878265, "Moja", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Level 4 Beast-Type monster from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Beast", level = 4, exclude = "graveyard" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
