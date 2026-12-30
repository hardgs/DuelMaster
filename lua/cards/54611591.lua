-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54611591, "Hallo, the Spirit of Tricks", function(c)
  c:continuous{ stat = { atk = function(g, t) return 800 * kit.count_per(g, { text = "fiend monster currently in your gy" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "fiend monster currently in your gy" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 800 ATK for each Fiend monster currently in your GY." }
  c:ignition{ range = { "monster" }, description = "Inflict 500 damage to your opponent for each Fiend monster in your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
