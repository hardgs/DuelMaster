-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65240384, "Big Shield Gardna", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "and if you do, negate the activation.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:trigger{ range = { "monster" }, description = "change it to Attack Position at the end of the Damage Step.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "attack" }) end }
end)
