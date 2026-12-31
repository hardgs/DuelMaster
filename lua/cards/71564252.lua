-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71564252, "Thunder King Rai-Oh", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "When your opponent would Special Summon exactly 1 monster (Quick Effect): You can send this face-up card to the GY; negate the Special Summon, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
