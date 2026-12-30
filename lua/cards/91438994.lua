-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91438994, "Genex Ally Bellflame", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "genex counter on the field" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "genex counter on the field" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each Genex Counter on the field." }
  c:trigger{ range = { "grave" }, description = "Inflict 300 damage to your opponent for each Genex Counter that was on this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
