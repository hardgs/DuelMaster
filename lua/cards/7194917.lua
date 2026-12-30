-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7194917, "Number 52: Diamond Crab King", function(c)
  c:trigger{ range = { "monster" }, description = "change it to Attack Position at the end of the Damage Step if it has no Xyz Materials.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "attack" }) end }
end)
