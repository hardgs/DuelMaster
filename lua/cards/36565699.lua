-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36565699, "Mental Seeker", function(c)
  c:ignition{
    range = { "monster" },
    description = "Choose 1 of those cards and remove it from play.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
