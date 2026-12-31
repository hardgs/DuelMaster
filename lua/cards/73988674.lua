-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73988674, "Tri-and-Guess", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If each player has an Extra Deck: Declare 1 Extra Deck monster card type (Fusion, Synchro, or Xyz); both players reveal their Extra Deck, and the player who has more cards of the declared card type gains 3000 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 3000, who = "me" })
    end,
  }
end)
