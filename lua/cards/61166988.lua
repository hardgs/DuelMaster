-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61166988, "Wild Nature's Release", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Beast or Beast-Warrior-Type monster; it gains ATK equal to its current DEF until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Beast-Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
