-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74130411, "Biofalcon", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 Machine-Type monster with 1000 or less ATK from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Machine", atkMax = 1000, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
