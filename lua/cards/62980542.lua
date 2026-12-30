-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62980542, "Destruction of Destiny", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send 3 cards from the top of your Deck to the Graveyard, and take 1000 damage for each Spell or Trap Card sent to the Graveyard this way.", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)
