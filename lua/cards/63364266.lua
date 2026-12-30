-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63364266, "Goyo Chaser", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "earth warrior-type synchro monster on the field (other than this card)" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "earth warrior-type synchro monster on the field (other than this card)" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each EARTH Warrior-Type Synchro Monster on the field (other than this card)." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your side of the field, but its ATK becomes halved.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
