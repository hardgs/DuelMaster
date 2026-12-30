-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76925842, "Darknight Parshath", function(c)
  c:trigger{ range = { "grave" }, description = "draw 1 card.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "dark monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "dark monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK for each DARK monster in your Graveyard." }
end)
