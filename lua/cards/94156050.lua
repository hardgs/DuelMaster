-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94156050, "Reverse Glasses", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Halve the ATK of all face-up monsters currently on the field, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "end_turn" })
    end,
  }
end)
