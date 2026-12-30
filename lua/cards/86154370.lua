-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86154370, "Hi-Speedroid Clear Wing Rider", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon up to 2 Level 7 WIND Synchro Monsters with different names from each other from your Extra Deck.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "WIND", level = 7, isSynchro = true }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
