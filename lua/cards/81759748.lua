-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81759748, "Dark Spider", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can increase the Level of 1 face-up Insect-Type monster you control by 2, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Insect", kind = "monster", level = 1, faceUp = true }, n = { min = 1, max = 1 } }, delta = 2, dur = "end_turn" })
    end,
  }
end)
