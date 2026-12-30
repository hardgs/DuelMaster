-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69954399, "Ekibyo Drakmord", function(c)
  c:continuous{ props = { "cannot_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster cannot attack." }
  c:activate{ range = { "hand" }, description = "Destroy the equipped monster at the end of its controller's 2nd turn after this card is activated.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "equipped" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
