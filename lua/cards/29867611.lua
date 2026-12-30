-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29867611, "Amaze Attraction Majestic Merry-Go-Round", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "equip this card to it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "amazement" } } }) end, operation = function(g) kit.op(g, { op = "equip", sel = { t = "target" } }) end }
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster gains 500 ATK." }
  c:activate{ description = "you can send this card to the GY instead.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:continuous{ stat = { atk = -500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster loses 500 ATK for each of your \"Attraction\" Traps equipped to a monster(s)." }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
