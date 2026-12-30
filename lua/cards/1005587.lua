-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1005587, "Void Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effects of 1 of those monsters with 2000 or more ATK", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
