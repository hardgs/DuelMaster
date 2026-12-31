-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81863068, "Hiro's Shadow Scout", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Your opponent draws 3 cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "opponent" })
    end,
  }
end)
