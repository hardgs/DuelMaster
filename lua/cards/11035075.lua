-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11035075, "Shichi-Go-San", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, equip this card to it.", operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
