-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21113684, "Supreme Arcanite Magician", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "spell counter on it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "spell counter on it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each Spell Counter on it." }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
