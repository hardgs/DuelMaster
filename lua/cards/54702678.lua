-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54702678, "Barbaroid, the Ultimate Battle Machine", function(c)
  c:ignition{ range = { "monster" }, description = "This card can make a second attack during each Battle Phase.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) kit.op(g, { op = "negate", destroy = false }) end }
  c:trigger{ range = { "grave" }, description = "Inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
