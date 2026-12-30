-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70383419, "Invoked Baybarron", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Virakam, the Divine Spirit of Artifice\" or 1 \"Gamma Summon\" from your Deck to your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DIVINE", names = { "virakam, the divine spirit of artifice" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
