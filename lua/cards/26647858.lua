-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26647858, "Hero Ring", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Warrior-Type monster with 1500 or less ATK; equip this card to that target. Monsters your opponent controls with 1900 or more ATK cannot attack that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Warrior", kind = "monster", atkMax = 1500 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
