-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67196946, "Star Blast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay any number of Life Points in multiples of 500; reduce the Level of 1 monster you control or that is in your hand by 1 for each 500 Life Points you paid, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
