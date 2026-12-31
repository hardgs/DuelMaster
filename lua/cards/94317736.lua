-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94317736, "Hidden Springs of the Far East", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase 2: The turn player can activate this effect; they gain 500 LP, and until the end of this turn apply these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
