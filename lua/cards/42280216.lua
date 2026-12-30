-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42280216, "Oracle of the Sun", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Fire Ant Ascator\" or \"Supay\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "FIRE", names = { "fire ant ascator" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
