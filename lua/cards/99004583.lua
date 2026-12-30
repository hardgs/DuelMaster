-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99004583, "Action Magic - Full Turn", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 Spell;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "spelltrap", who = "both", kind = "spell" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "noop" }) end }
end)
