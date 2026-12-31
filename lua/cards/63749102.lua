-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63749102, "Exarion Universe", function(c)
  c:ignition{
    range = { "monster" },
    description = "These effects last until the end of this turn.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
