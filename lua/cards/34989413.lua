-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34989413, "Reprodocus", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
