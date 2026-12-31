-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99397762, "Cipher Bit", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Galaxy-Eyes\" or \"Cipher\" Xyz Monster you control; attach this card to it as an Xyz Material, and if you do, the next time it would be destroyed by battle or card effect this turn, it is not destroyed.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "galaxy-eyes", "cipher" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
