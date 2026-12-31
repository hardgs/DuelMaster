-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42548470, "Weights & Zenmaisures", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 face-up \"Wind-Up\" monsters you control with different Levels; your opponent chooses 1 of them, and the Level of the other monster becomes the same as the chosen monster's, until the End Phase. Then, if your opponent chose the monster with a lower Level, you can draw 1 card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "wind-up" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
