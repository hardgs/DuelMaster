-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100464002, "Black Shasta", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = -2400, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster loses 2400 ATK." }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
