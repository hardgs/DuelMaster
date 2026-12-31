-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83467607, "Nature's Reflection", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During this turn, any effect activated by your opponent that would inflict damage becomes an effect that inflicts damage to their Life Points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
