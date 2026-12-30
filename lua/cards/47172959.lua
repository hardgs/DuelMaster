-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47172959, "Yubel - The Loving Defender Forever", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent for each material used.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects, also you take no battle damage from battles involving this card." }
  c:trigger{ range = { "monster" }, description = "and if you do, banish that monster.", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, mandatory = true, event = "battle_end", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
