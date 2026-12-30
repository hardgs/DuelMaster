-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75416738, "Traptrix Arachnocampa", function(c)
  c:quick{ range = { "monster" }, description = "You can Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Insect or Plant monsters.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
