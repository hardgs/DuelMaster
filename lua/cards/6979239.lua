-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6979239, "Woodland Sprite", function(c)
  c:ignition{
    range = { "monster" },
    description = "Inflict 500 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
