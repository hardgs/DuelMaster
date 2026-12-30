-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16306932, "Odd-Eyes Revolution Dragon", function(c)
  c:ignition{ range = { "spell" }, description = "destroy this card, and if you do, Special Summon that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Dragon", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "Add 1 Level 8 or lower Dragon Pendulum Monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", levelMax = 8, typeInc = "Pendulum", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
