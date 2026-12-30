-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60493189, "Elemental HERO Plasma Vice", function(c)
  c:trigger{ range = { "monster" }, description = "inflict piercing Battle Damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can discard 1 card to target 1 Attack Position monster your opponent controls;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
