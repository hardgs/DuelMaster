-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71519605, "Oshaleon", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Reptile-Type monster with 500 or less ATK from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", atkMax = 500, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
