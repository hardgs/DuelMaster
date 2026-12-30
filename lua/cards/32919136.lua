-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32919136, "Falling Down", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "equip this card to it.", operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
