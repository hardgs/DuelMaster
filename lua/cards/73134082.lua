-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73134082, "Final Flame", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Inflict 600 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 600, who = "opponent" })
    end,
  }
end)
