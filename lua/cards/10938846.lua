-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10938846, "Rainbow Bridge of the Heart", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, add 1 \"Crystal\" Spell/Trap from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "crystal" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
