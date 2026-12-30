-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63899465, "Rescue-ACE HQ", function(c)
  c:ignition{ range = { "monster" }, description = "shuffle them into the Deck", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 4, max = 4 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "rescue-ace" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
