-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50122883, "Bite Shoes", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Change the battle position of 1 face-up monster on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
