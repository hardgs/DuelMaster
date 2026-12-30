-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34550857, "Lyrilusc - Cobalt Sparrow", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 1 Winged Beast-Type monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", level = 1, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
end)
