-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9831539, "Tannhauser Gate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 2 monsters you control of the same Type with 1000 or less ATK; both monsters' Levels become the combined Levels of those 2 monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", atkMax = 1000 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
