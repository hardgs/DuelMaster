-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92346415, "Psychic Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Psychic-Type monster. While your LP is lower than your opponent's, the equipped monster gains ATK equal to the difference (max. 2000).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Psychic", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
