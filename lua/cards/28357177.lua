-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28357177, "Hade-Hane", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can return up to 3 monsters on the field to the owner's hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
