-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75524092, "Vicious Claw", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "equipped" } }) end, description = "The equipped monster gains 300 ATK." }
  c:activate{ range = { "hand" }, description = "After that, Special Summon 1 \"Evil Token\" (Fiend-Type/DARK/Level 7/ATK 2500/DEF 2500) on your opponent's side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "opponent", where = "deck", filter = { where = "field", who = "opponent", kind = "monster", attribute = "DARK", names = { "evil token" }, level = 7, atk = 2500, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:trigger{ event = "left_field", range = { "spell" }, mandatory = true, description = "When the equipped monster leaves the field, destroy this card.", condition = function(g) local uid = g:flag(g.card, 'equip') return uid ~= nil and g.eventCard ~= nil and g.eventCard.uid == uid end, operation = function(g) g:destroy({ g.card }) end }
end)
