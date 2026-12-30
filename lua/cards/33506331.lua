-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33506331, "Clear Cube", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster that mentions \"Clear World\" from your Deck.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "clear world" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
