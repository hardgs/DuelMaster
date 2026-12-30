-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72664875, "Crimson Nova Trinity the Dark Cubic Lord", function(c)
  c:trigger{ range = { "monster" }, description = "Halve your opponent's LP.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "halveLp", who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "this card can make a second attack during this Battle Phase.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) end }
end)
