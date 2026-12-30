-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13893596, "Exodius the Ultimate Forbidden Lord", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "normal monster in your graveyard" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "normal monster in your graveyard" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each Normal Monster in your Graveyard." }
  c:trigger{ range = { "grave" }, description = "banish it instead.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
