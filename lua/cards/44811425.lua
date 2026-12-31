-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44811425, "Worm Linx", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: During each End Phase, if this card is face-up, draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
