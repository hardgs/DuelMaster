-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81489939, "Stygian Dirge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Reduce the Levels of all monsters your opponent controls by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
