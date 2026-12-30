-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67934141, "Ultimate Baseball Kid", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "face-up fire monster on the field, except this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "face-up fire monster on the field, except this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each face-up FIRE monster on the field, except this card." }
  c:ignition{ range = { "monster" }, description = "inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
