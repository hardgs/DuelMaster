-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68625727, "Prediction Princess Petalelf", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can change all face-up Attack Position monsters your opponent controls to face-up Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
