-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39943352, "Daidaratant the Ooze Giant", function(c)
  c:ignition{ range = { "spell" }, description = "attach this card to it as material.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "attach", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can place this card in your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
