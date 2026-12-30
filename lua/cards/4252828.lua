-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4252828, "Mermaid Archer", function(c)
  c:ignition{ range = { "monster" }, description = "equip that target to this card.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, levelMax = 3 } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "you can destroy the monster equipped to it with this effect, instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
