-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88513608, "Card of Sacrifice", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 2 cards, if the combined ATK of all your face-up Attack Position monsters (minimum 2) is less than the ATK of your opponent's face-up monster with the lowest ATK.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
