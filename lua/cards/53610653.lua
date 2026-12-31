-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53610653, "Bound Wand", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Spellcaster monster that has a Level. It gains ATK equal to its Level x 100.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Spellcaster", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
