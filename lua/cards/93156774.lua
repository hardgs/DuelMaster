-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93156774, "Vanquish Soul Hollie Sue", function(c)
  c:quick{ range = { "monster" }, description = "Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 non-Psychic \"Vanquish Soul\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vanquish soul" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
