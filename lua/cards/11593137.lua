-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11593137, "Chaos Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Pay 2000 LP;", cost = function(g) if kit.pay(g, { op = "payLp", n = 2000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
