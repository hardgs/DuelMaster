-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30979619, "SPYRAL GEAR - Big Red", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "equip", sel = { t = "target" } }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
