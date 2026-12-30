-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26511269, "Penalty Game \"GREED, the Illusion of Avarice\"", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 400 damage to your opponent for each card in their hand, then if the total number of cards in their hand, field, and GY is 20 or more", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)
