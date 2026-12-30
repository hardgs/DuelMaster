-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33578406, "Original Bamboo Sword", function(c)
  c:continuous{ stat = { atk = 0, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster gains 0 ATK." }
  c:activate{ range = { "hand" }, description = "You can destroy all monsters your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
