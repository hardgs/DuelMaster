-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74741494, "Level Tuning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Reduce the Level of all face-up monsters you control by 1, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
