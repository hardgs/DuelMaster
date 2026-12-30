-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76076738, "Dragon Nails", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 600 ATK, also it cannot be destroyed by your opponent's card effects.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 600, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon that monster", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
