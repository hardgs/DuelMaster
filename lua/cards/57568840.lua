-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57568840, "Delta Flyer", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can select 1 other face-up monster you control and increase its Level by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
