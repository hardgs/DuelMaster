-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84877802, "Magnum Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Warrior-Type monster. Apply this effect, depending on its battle position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Warrior", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
