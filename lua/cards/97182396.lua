-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97182396, "Amaze Attraction Viking Vortex", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "equip this card to it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "amazement" } } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) kit.op(g, { op = "negateAttack" }) end }
  c:quick{ range = { "spell" }, speed = 2, description = "Return it to the hand.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
