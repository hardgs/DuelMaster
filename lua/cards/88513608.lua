-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88513608, "Card of Sacrifice", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Draw 2 cards, if the combined ATK of all your face-up Attack Position monsters (minimum 2) is less than the ATK of your opponent's face-up monster with the lowest ATK. You cannot Summon or change Battle Position the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
