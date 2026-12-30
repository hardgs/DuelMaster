-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9839115, "Vagnawa the Moon-Eating Dragon", function(c)
  c:continuous{ stat = { atk = function(g, t) return 300 * kit.count_per(g, { text = "level that the non-tuners used had" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "level that the non-tuners used had" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 300 ATK for each Level that the non-Tuners used had" }
  c:ignition{ range = { "monster" }, description = "inflict 300 damage to your opponent for each Level that the Tuner used had.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
