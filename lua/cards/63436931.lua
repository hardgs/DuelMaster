-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63436931, "Crimson Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spell/Trap that mentions \"Crimson Dragon\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "crimson dragon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
