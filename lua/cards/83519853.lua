-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83519853, "Ignoble Knight of High Laundsallyn", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Noble Knight\" or \"Noble Arms\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "noble knight" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
