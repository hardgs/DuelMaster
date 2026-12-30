-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80908502, "Elemental HERO Captain Gold", function(c)
  c:ignition{ range = { "monster" }, description = "add 1 \"Skyscraper\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "skyscraper" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
