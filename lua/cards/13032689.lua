-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13032689, "Xyz Unit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a face-up Xyz Monster. It gains ATK equal to its Rank x 200.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
