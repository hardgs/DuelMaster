-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79816536, "Summoner's Art", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 5 or higher Normal Monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", levelMin = 5, isNormal = true, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
