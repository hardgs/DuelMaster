-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63845230, "Eater of Millions", function(c)
  c:continuous{ stat = { atk = function(g, t) return 100 * kit.count_per(g, { text = "face-down banished card" }) end, def = function(g, t) return 100 * kit.count_per(g, { text = "face-down banished card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 100 ATK/DEF for each face-down banished card." }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster, face-down.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
