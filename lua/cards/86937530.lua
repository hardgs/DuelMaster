-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86937530, "Fairy Tail - Luna", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spellcaster monster with 1850 ATK from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", atk = 1850, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
