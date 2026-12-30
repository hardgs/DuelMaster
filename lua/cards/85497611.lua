-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85497611, "Odd-Eyes Wizard Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Odd-Eyes\" monster from your Deck or GY, except \"Odd-Eyes Wizard Dragon\"", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "odd-eyes" }, exclude = "odd-eyes wizard dragon" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Spiral Flame Strike\" from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spiral flame strike" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
