-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82190203, "Wings of Light", function(c)
  c:ignition{ range = { "monster" }, description = "Add 1 \"Supreme King Dragon\" or \"Supreme King Gate\" Pendulum Monster from your Deck to your hand, or if you control \"Supreme King Z-ARC\"", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "supreme king dragon" }, typeInc = "Pendulum", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon it instead.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
