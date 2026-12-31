-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34244455, "Star Staring Starling", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains an effect based on your Main Monster Zone it is in.\n\u{25cf} Leftmost: Increase its Level by 4.\n\u{25cf} Rightmost: Increase its Level by 3.\n\u{25cf} Center: Increase its Level by 2.\n\u{25cf} Others: Increase its Level by 1.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 4, dur = "end_turn" })
      kit.op(g, { op = "level", sel = { t = "event", n = { min = 1, max = 99, all = true } }, delta = 3, dur = "end_turn" })
      kit.op(g, { op = "level", sel = { t = "event", n = { min = 1, max = 99, all = true } }, delta = 2, dur = "end_turn" })
      kit.op(g, { op = "level", sel = { t = "event", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
end)
