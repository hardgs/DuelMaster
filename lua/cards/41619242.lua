-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41619242, "Scareclaw Straddle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of the following effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
