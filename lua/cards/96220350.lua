-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96220350, "Idaten the Conqueror Star", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 5 Warrior monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Warrior", level = 5, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:continuous{ stat = { atk = function(g, t) return 200 * kit.count_per(g, { text = "card discarded" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "card discarded" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 200 ATK for each card discarded." }
end)
