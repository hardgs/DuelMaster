-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79636594, "Block Spider", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", race = "Insect", exclude = "this one" } } }) end, description = "Your opponent cannot target Insect-Type monsters for attacks, except this one." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Block Spider\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "block spider" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
