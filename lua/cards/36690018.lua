-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36690018, "Reversal of Fate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 \"Arcana Force\" monster you control. That monster's effect is now treated as the opposite coin toss result.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
