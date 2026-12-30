-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69243953, "Butterfly Dagger - Elma", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster gains 300 ATK." }
  c:activate{ range = { "hand" }, description = "You can return this card to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
