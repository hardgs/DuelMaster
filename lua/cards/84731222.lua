-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84731222, "Memories of Hope", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw cards equal to the number of \"Number\" Xyz Monsters with different names you control. You can only activate 1 \"Memories of Hope\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
