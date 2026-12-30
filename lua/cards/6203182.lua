-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6203182, "Two Toads with One Sting", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it to your opponent's field, but negate its effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:trigger{ range = { "spell" }, description = "destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "left_field" } }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster cannot attack or be targeted for an attack." }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
