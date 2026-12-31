-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71249758, "D2 Shield", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-up Defense Position monster you control. Its DEF becomes double its original DEF.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", factor = 2, dur = "permanent" })
    end,
  }
end)
