-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94068856, "Time Passage", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Increase the Level of 1 face-up \"Fortune Lady\" monster you control by 3, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "fortune lady" }, kind = "monster", level = 1, faceUp = true }, n = { min = 1, max = 1 } }, delta = 3, dur = "end_turn" })
    end,
  }
end)
