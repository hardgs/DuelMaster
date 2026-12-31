-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23171610, "Limiter Removal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Double the ATK of all Machine monsters you currently control, until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 99, all = true } }, key = "atk", factor = 2, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the End Phase of this turn, destroy those monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
