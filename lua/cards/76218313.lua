-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76218313, "Dragon Buster Destruction Sword", function(c)
  c:ignition{ range = { "monster" }, description = "equip this monster from your hand or your side of the field to that target.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any", names = { "buster blader" } } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:continuous{ appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "your opponent cannot Special Summon monsters from the Extra Deck." }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
