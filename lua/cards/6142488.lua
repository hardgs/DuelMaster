-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6142488, "Fluffal Mouse", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 2 copies of \"Fluffal Mouse\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "fluffal mouse" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
