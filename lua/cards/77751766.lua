-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77751766, "Summer Schoolwork Successful!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy this card, and if you do, gain 4000 LP, then Set 1 \"Schoolwork\" Trap from your Deck or GY, then if you have 1 or less cards in your Deck, you win the Duel.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
