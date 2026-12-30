-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84613836, "Swiftstrike Armor", function(c)
  c:ignition{ range = { "monster" }, description = "You can reveal it;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "draw", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "draw", who = "both" }) end, cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
