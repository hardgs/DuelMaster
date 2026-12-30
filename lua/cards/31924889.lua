-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31924889, "Arcanite Magician", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "spell counter on it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "spell counter on it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each Spell Counter on it." }
  c:ignition{ range = { "monster" }, description = "destroy that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
