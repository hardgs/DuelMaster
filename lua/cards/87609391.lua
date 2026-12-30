-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87609391, "Raptor's Ultimate Mace", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 1000 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Rank-Up-Magic\" Spell Card from your Deck to your hand, and if you do, you take no battle damage from that battle.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "rank-up-magic" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
