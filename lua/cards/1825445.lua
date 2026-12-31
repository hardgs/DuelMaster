-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1825445, "Super Quantal Union - Magnaformation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target \"Super Quant\" cards on the field with card effects during your Main Phase 1. You can target 1 \"Super Quant\" Xyz Monster you control; attach 1 other face-up monster you control to it as material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "super quant" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
