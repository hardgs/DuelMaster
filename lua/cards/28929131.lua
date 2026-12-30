-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28929131, "Zaphion, the Timelord", function(c)
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle or card effects." }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no battle damage from attacks involving this card." }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:trigger{ range = { "monster" }, description = "Shuffle this card into the Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "self" }, pos = "shuffle" }) end }
end)
