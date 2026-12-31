-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60577362, "Overpowering Eye", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Zombie monster you control with 2000 or less ATK; it can attack directly this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Zombie", kind = "monster", atkMax = 2000 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
