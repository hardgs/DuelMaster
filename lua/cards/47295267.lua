-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47295267, "Cybernetic Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 face-up Machine-Type Fusion Monster you control and remove it from play until the End Phase of this turn. When that monster is returned to the field, double its ATK. During your next Standby Phase, destroy it.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
