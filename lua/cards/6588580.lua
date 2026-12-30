-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6588580, "Thermal Genex", function(c)
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "fire monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "fire monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 200 ATK for each FIRE monster in your Graveyard." }
  c:trigger{ range = { "grave" }, description = "inflict 200 damage to your opponent for each \"Genex\" monster in your Graveyard.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
