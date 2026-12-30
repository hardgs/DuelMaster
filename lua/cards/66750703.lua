-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66750703, "Fire Fortress atop Liang Peak", function(c)
  c:ignition{ range = { "monster" }, description = "Add 1 Beast-Warrior monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast-Warrior", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Beast-Warrior monster from your Deck or Extra Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Beast-Warrior" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
