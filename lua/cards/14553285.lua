-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14553285, "Arcanite Magician/Assault Mode", function(c)
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "spell counter on it" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "spell counter on it" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each Spell Counter on it." }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Arcanite Magician\" from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "arcanite magician" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
