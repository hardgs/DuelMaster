-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2411269, "Agave Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 100 damage to your opponent for each Dragon.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 100, who = "opponent" }) end }
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "dinosaur" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "dinosaur" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each Dinosaur." }
end)
