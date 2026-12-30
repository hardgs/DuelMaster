-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9298235, "Fluffal Crane", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add it to your hand", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
