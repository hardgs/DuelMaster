-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55272555, "Mementotlan-Horned Dragon", function(c)
  c:trigger{ range = { "grave" }, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed" }, reason = "effect" }) end, event = "destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", faceUp = true, names = { "memento" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
