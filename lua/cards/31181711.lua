-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31181711, "Superheavy Samurai Soulshield Wall", function(c)
  c:ignition{ range = { "monster" }, description = "equip this monster from your hand or your side of the field to that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "superheavy samurai" } } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) kit.op(g, { op = "negateAttack" }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
