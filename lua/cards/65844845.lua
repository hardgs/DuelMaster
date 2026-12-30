-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65844845, "Inzektor Giga-Cricket", function(c)
  c:ignition{ range = { "grave" }, description = "equip this card from the Graveyard to that target.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "inflict piercing Battle Damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "equipped" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
