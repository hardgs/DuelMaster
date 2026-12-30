-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39987164, "Vylon Disigma", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card to target 1 face-up Attack Position Effect Monster your opponent controls;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
