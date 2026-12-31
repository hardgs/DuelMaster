-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16435215, "Dragged Down into the Grave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Both players reveal their hands, each chooses 1 card from their opponent's hand, then you discard the chosen cards from both players' hands, then both players draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "both" })
    end,
  }
end)
