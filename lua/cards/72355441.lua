-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72355441, "Xyz Gift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 2 or more face-up Xyz Monsters: Detach 2 Xyz Materials from a monster you control and draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
