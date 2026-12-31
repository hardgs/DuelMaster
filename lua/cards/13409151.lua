-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13409151, "Desertapir", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Flip 1 face-up monster on the field into face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
