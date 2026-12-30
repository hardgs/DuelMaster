-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11501629, "Kickfire", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card to the Graveyard;", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
