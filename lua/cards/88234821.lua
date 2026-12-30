-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88234821, "Dragunity Knight - Areadbhair", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
