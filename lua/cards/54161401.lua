-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54161401, "Naturia Rock", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "you can send the top card of your Deck to the Graveyard to Special Summon this card from your hand.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "trap" }) end, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
