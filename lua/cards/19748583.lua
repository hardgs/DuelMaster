-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19748583, "Gwenhwyfar, Queen of Noble Arms", function(c)
  c:ignition{ range = { "monster" }, description = "equip this card from your hand or Graveyard to that target.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "noble knight" } } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster gains 300 ATK." }
  c:ignition{ range = { "monster" }, description = "you can destroy this card instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can destroy that monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
