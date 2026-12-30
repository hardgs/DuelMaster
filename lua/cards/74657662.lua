-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74657662, "Vylon Material", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 600 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 600, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Vylon\" Spell Card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vylon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
