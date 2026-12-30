-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83866861, "Frightfur Chimera", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon that monster to your field, but its ATK is halved.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "monster you control that is owned by your opponent" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster you control that is owned by your opponent" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 300 ATK for each monster you control that is owned by your opponent." }
end)
